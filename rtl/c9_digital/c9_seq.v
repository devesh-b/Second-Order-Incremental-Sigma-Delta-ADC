// C9 fs_tick sequencer: slot counter c (slot = N+2 fs cycles), frame_ctr, reset window, chop,
// forced y[0] / retime flop, analog control outputs (all active high). All updates on fs_tick.
module c9_seq #(
    parameter PW_BITS   = 16,   // D85: rstb held until 2^PW_BITS fs cycles after the synchronised rst_n release
    parameter BIAS_BITS = 8,    // D85: and bias_ok high for 2^BIAS_BITS consecutive fs cycles
    parameter OVL_R     = 28    // D116: run of identical y bits that flags the overload (must be 2..31, 5-bit counter)
) (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        fs_tick,
    input  wire        comp_in,
    input  wire [1:0]  n_code,       // active config
    input  wire        sys_en_n,
    input  wire        ota_en_n,
    input  wire        cfg_change,
    input  wire        boost_n,      // O1: active boost after this edge (act_n[3])
    input  wire        boost_a,      // O1: active boost before this edge (act[3])
    input  wire        rl_n,         // D156: active config bit 13 after this edge (act_n[13]): 4-cycle window in every slot
    input  wire        bias_ok_s,    // C6 bias_ok, already synchronised (2 FF), active high
    input  wire        order2,       // active config order bit (1 = order 2); the D116 detector is off in order 1
    output wire        latch,        // this fs_tick starts an even slot (pair boundary)
    output wire        load,         // this fs_tick ends a slot (hold load), not the boot tick
    output reg         boot,         // waiting for the first slot after rst
    output reg         inv_pair,     // current pair is invalid (D45 e)
    output reg [7:0]   slot_ctr,     // frame_ctr of the current slot
    output reg         rst_analog,
    output reg         sys_swap,
    output reg         ota_chop,
    output reg         y_force,
    output reg         bit_valid,
    output reg         acc_clear,    // c == 1: the edge that ends it clears the accumulators
    output reg         y_dac,        // the retimed DAC flop = decimator input = raw bit
    output reg         ovl_prev      // D116: the previous slot held a run of >= OVL_R identical bits (tag invalid = inv_pair | ovl_prev)
);
    // D85 VAPWR-good counters (fs_tick domain). Bit PW_BITS / BIAS_BITS is the sticky done flag (counter holds).
    reg [PW_BITS:0]   pw_ctr;
    reg [BIAS_BITS:0] b_ctr;
    wire pwr_ok = pw_ctr[PW_BITS] & b_ctr[BIAS_BITS];
    reg [12:0] c;
    reg        w4;                                              // O1: this slot has the 4-cycle analog reset window
    wire [12:0] c_last = (13'd64 << {n_code, 1'b0}) | {11'd0, w4, 1'b1};   // N + R - 1 (R = 2 or 4 analog reset cycles; the low 6 bits of 64 << k are 0)
    wire       slot_start = boot | (c == c_last);
    wire       bup  = boost_n & (boot | ~boost_a);              // boost-up at this slot start (latch edge), or boost = 1 at the boot (slot 0) edge
    wire       w4_n = slot_start ? (bup | rl_n) : w4;       // D156: boost-up OR rl; one flop, R stays 2 or 4 (never 6)
    wire [12:0] c_n    = slot_start ? 13'd0 : c + 13'd1;
    wire [7:0] ctr_n   = (slot_start & ~boot) ? slot_ctr + 8'd1 : slot_ctr;
    assign load  = fs_tick & slot_start & ~boot;
    assign latch = fs_tick & slot_start & ~ctr_n[0];
    wire c_ra = w4 ? (c == 13'd2) : (c == 13'd0);                 // c == R - 2
    wire c_rb = w4 ? (c == 13'd3) : (c == 13'd1);                 // c == R - 1
    wire rst_n_nx = slot_start | (c == 13'd0) | (w4 & ((c == 13'd1) | (c == 13'd2)));   // c_n < R
    // D116 overload detector: run of identical y_dac bits counted on fs_tick & bit_valid (the forced y[0] included,
    // the reset window excluded), cleared on the acc_clear edge so a run never crosses a slot. run = 0: no previous bit.
    localparam [4:0] R5 = OVL_R;
    reg  [4:0] run;
    reg        y_last, ovl_slot;
    wire       same   = (run != 5'd0) & (y_dac == y_last);
    wire [4:0] run_n  = !same ? 5'd1 : ((run == R5) ? run : run + 5'd1);   // saturates at OVL_R
    wire       hit    = bit_valid & ~acc_clear & order2 & (run_n == R5);   // this edge completes (or holds) a run of OVL_R
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            run <= 5'd0; y_last <= 1'b0; ovl_slot <= 1'b0; ovl_prev <= 1'b0;
        end else if (fs_tick) begin
            if (acc_clear)      begin run <= 5'd0; y_last <= 1'b0; end
            else if (bit_valid) begin run <= run_n; y_last <= y_dac; end
            if (load) begin ovl_prev <= ovl_slot | hit; ovl_slot <= 1'b0; end   // clear beats set; the last bit y[N-1] is consumed on this edge
            else if (hit) ovl_slot <= 1'b1;
        end
    end
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            c <= 13'd0; w4 <= 1'b0; boot <= 1'b1; inv_pair <= 1'b1; slot_ctr <= 8'd0;
            rst_analog <= 1'b1; sys_swap <= 1'b0; ota_chop <= 1'b0; y_force <= 1'b0;
            pw_ctr <= {(PW_BITS+1){1'b0}}; b_ctr <= {(BIAS_BITS+1){1'b0}};
            bit_valid <= 1'b0; acc_clear <= 1'b0; y_dac <= 1'b0;
        end else begin
            if (fs_tick) begin
                boot       <= ~pwr_ok;                  // D85: stay in boot (rst_analog = 1, no slot) until VAPWR-good
                if (!pw_ctr[PW_BITS])   pw_ctr <= pw_ctr + 1'b1;
                if (!pwr_ok)            b_ctr  <= !bias_ok_s ? {(BIAS_BITS+1){1'b0}} : (b_ctr[BIAS_BITS] ? b_ctr : b_ctr + 1'b1);   // D88: a low sample restarts the run until release; saturates at done
                c          <= c_n;
                w4         <= w4_n;
                slot_ctr   <= ctr_n;
                if (latch) inv_pair <= boot | cfg_change;       // first pair after rst, or after a change
                rst_analog <= rst_n_nx;
                bit_valid  <= ~rst_n_nx;
                acc_clear  <= c_ra & ~slot_start;
                y_force    <= c_rb;
                y_dac      <= c_rb ? 1'b1 : comp_in;    // D74: capture comp_in on fs_tick; forced y[0] = +1 (3.7a a)
                ota_chop   <= ota_en_n & ~rst_n_nx & c_n[0];    // n mod 2 = c mod 2, 0 in reset
                if (slot_start) sys_swap <= sys_en_n & ctr_n[0];
            end
        end
    end
`ifdef FORMAL
    wire [12:0] rw = w4 ? 13'd4 : 13'd2;        // R (formal helper only)
    // ---- D116 formal properties (tb/formal/c9_props.sby defines FORMAL; ignored by synthesis and lint). F20-F25.
    reg        f_ok = 1'b0, f_pr = 1'b0, f_pfs = 1'b0, f_pld = 1'b0, f_pslot = 1'b0, f_pprev = 1'b0, f_phit = 1'b0, f_pexp = 1'b0;
    reg  [5:0] f_len = 6'd0, f_n = 6'd0;       // shadow: UNsaturated run length (6 bit), bit index since acc_clear
    reg        f_pw = 1'b0, f_pss = 1'b0, f_pbup = 1'b0;
    reg        f_last = 1'b0, f_any = 1'b0, f_first = 1'b1;
    wire       f_same = !f_first & (y_dac == f_last);
    wire [5:0] f_len_n = f_same ? f_len + 6'd1 : 6'd1;
    wire       f_cnt = fs_tick & bit_valid & ~acc_clear;
    wire       f_any_n = f_any | (f_cnt & (f_len_n >= {1'b0, R5}));       // some run >= OVL_R among the samples since acc_clear
    always @(posedge clk) begin
        f_pw <= w4; f_pss <= fs_tick & slot_start; f_pbup <= bup | rl_n; f_ok <= 1'b1; f_pr <= rst_n; f_pfs <= fs_tick; f_pld <= load; f_pslot <= ovl_slot; f_pprev <= ovl_prev; f_phit <= fs_tick & hit;
        f_pexp <= order2 & f_any_n;
        if (!rst_n) begin f_len <= 6'd0; f_n <= 6'd0; f_last <= 1'b0; f_any <= 1'b0; f_first <= 1'b1; end
        else if (fs_tick) begin
            if (acc_clear) begin f_len <= 6'd0; f_n <= 6'd0; f_any <= 1'b0; f_first <= 1'b1; end
            else if (bit_valid) begin f_len <= f_len_n; f_n <= f_n + 6'd1; f_last <= y_dac; f_first <= 1'b0; f_any <= f_any_n; end
            if (load) f_any <= 1'b0;
        end
    end
    wire f_chk = f_ok & f_pr & rst_n;
    always @(posedge clk) begin
        if (f_chk) begin
            // F20: ovl_slot rises only on a counted hit (never on the load edge), falls only on the load edge
            if (ovl_slot && !f_pslot) assert (f_phit && !f_pld);
            if (!ovl_slot && f_pslot) assert (f_pld);
            // F21: ovl_prev changes only on the load edge, and then takes ovl_slot | hit of that edge (clear beats set)
            if (ovl_prev != f_pprev) assert (f_pld);
            if (f_pld) assert (ovl_prev == (f_pslot | f_phit));
            // F22 (shadow counter, independent formulation): ovl_prev after a load = order 2 and some run >= OVL_R since acc_clear
            if (f_pld) assert (ovl_prev == f_pexp);
            // F23: counter never above OVL_R; zero in the first counted state (c = R) of every slot
            assert (run <= R5);
            if (bit_valid && y_force) assert (run == 5'd0);
            // F24: order 1 never sets the slot flag
            assert (order2 || !ovl_slot);
            // Strengthening invariants for unbounded k-induction (each is true in every reachable state):
            // H0: pwr_ok is sticky (pw_ctr done bit and b_ctr, which only moves while !pwr_ok, never clear), and boot falls only on pwr_ok
            assert (boot || pwr_ok);
            // H1: in boot (slot_start = 1, rst_n_nx = 1) bit_valid is 0 from reset on, so no hit can set ovl_slot; with F20 this
            //     means act (order2) can only change (latch, an even-slot load edge or the boot tick) while ovl_slot = 0, so F24 persists
            assert (!boot || (!bit_valid && !ovl_slot));
            // H2: the one-hot slot-phase flops follow c exactly (acc_clear <= (c==0)&~slot_start with c_last >= 129, so c_n==1 iff c==0 & ~slot_start;
            //     y_force <= (c==1)); with the acc_clear edge clearing run this makes F23 (run == 0 at c == 2) inductive
            // H3: boot holds c at 0 (slot_start = 1 forces c_n = 0; reset gives c = 0); without it c == 1 & boot could pulse y_force at c = 0
            assert (!boot || c == 13'd0);
            // H7 (window rule): rw is 2 or 4 and the window flag changes only on a slot_start edge
            assert (rw == 13'd2 || rw == 13'd4);
            // H5: c never exceeds c_last (c counts up to c_last then slot_start wraps it to 0; n_code, hence c_last, changes only on a
            //     latch edge, which is a slot_start edge, so c = 0 there); this makes rst_n_nx == (c_n < 2) so no wrap through 8191
            assert (c <= c_last);
            // H6: bit_valid <= ~rst_n_nx, i.e. bit_valid is set exactly from c = 2 on (c = 0 and c = 1 are the reset window)
            assert (bit_valid == (c >= rw));
            // H4 (links the F22 shadow counter to the RTL counter; all hold in every reachable state):
            //   c < 2 (after the load edge until the acc_clear edge, run may still hold the last slot's stale value): flag and shadow are clear
            assert (c >= rw || (!ovl_slot && !f_any));
            //   from c = 2 on (acc_clear has cleared run, y_last, f_len, f_first together): run == 0 iff no bit counted yet (f_first)
            if (c >= rw) begin
                assert (f_first == (run == 5'd0));
                //   the last counted bit is the same in both; run below OVL_R is exactly the unsaturated shadow length; saturated run implies f_any
                if (!f_first) assert (f_last == y_last);
                if (run < R5) assert ({1'b0, run} == f_len);
                if (run == R5) assert (f_any);
            end
            //   with order 2 (it can only change on a load/boot edge, where both flag and shadow clear) the shadow and the RTL slot flag agree
            if (order2) assert (f_any == ovl_slot);
            // F28 (window rule): w4 changes only on a slot_start edge (f_pss = previous edge was a slot_start tick)
            if (w4 != f_pw) assert (f_pss);
            // F29 (O1 + D156 rule): on a slot_start edge w4 takes (boost_n & (boot | ~boost_a)) | rl_n of that edge; slot 0 with boost = 1 is a boost-up; rl_n = config bit 13 (4 always)
            if (f_pss) assert (w4 == f_pbup);
            // F30: a slot that is not a boost-up has the 2-cycle window, rst_analog is exactly c < 2 / c < 4
            assert (acc_clear == (c + 13'd1 == rw));
            assert (y_force == (c == rw));
        end
        // F26: every D116 flop is 0 in the cycle after rst_n was low (black-box unobservable: pair 0 is invalid anyway)
        if (f_ok && !f_pr) assert (!ovl_prev && !ovl_slot && run == 5'd0 && !y_last);
        // covers
        if (f_chk) begin
            cover (fs_tick & hit & load & !ovl_slot);                 // hit on the last bit y[N-1] (load edge)
            cover (fs_tick & hit & !ovl_slot & (f_n == {1'b0, R5} - 6'd1));   // first possible hit: n = R - 1
            cover (ovl_prev & inv_pair);                              // ovl_prev with inv_pair
            cover (ovl_prev & !inv_pair);                             // flag alone invalidates
            cover (fs_tick & load & ovl_slot & ovl_prev);             // consecutive overloaded slots
        end
    end
`endif
`ifdef FORMAL_SLOT
    // F34 / F35 (O1, formal only; own macro so it can run alone under abc pdr, the FORMAL block does not close under pdr):
    // the slot length and the window rule restated from SPEC (CL-65), independent of c_last / bup / w4 as coded above.
    //   F34: c_last == N + R - 1 with N from an independent case on n_code and R = 4 if the slot's window flag f_rx else 2
    //   F35: w4 == f_rx, f_rx <= (boost_n & (boot | ~boost_a)) | rl_n on every slot_start tick (boost-up, or slot 0 with boost = 1, or config bit 13 = 4 always)
    wire [12:0] f_N = (n_code == 2'd0) ? 13'd64 : (n_code == 2'd1) ? 13'd256 : (n_code == 2'd2) ? 13'd1024 : 13'd4096;
    reg  f_rx, f_run = 1'b0;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) f_rx <= 1'b0;
        else if (fs_tick & slot_start) f_rx <= (boost_n & !(boost_a & !boot)) | rl_n;
    end
    always @(posedge clk) begin
        f_run <= 1'b1;
        if (f_run & rst_n) begin
            assert (c_last == f_N + (f_rx ? 13'd4 : 13'd2) - 13'd1);   // F34
            assert (w4 == f_rx);                                        // F35
        end
    end
`endif
endmodule
