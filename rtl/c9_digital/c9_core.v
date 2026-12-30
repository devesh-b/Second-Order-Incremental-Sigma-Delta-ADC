// C9 digital macro core (one clock domain, clk = 48 MHz). Macro top (D72): no tt_um_ prefix; tt_um_sd_adc_c9 is a sim-only wrapper.
/* verilator lint_off DECLFILENAME */  // file keeps its c9_core.v name (tb/ file lists); module is sd_adc_c9
module sd_adc_c9 #(
    parameter PW_BITS   = 16,
    parameter BIAS_BITS = 8,
    parameter OVL_R     = 28   // D116
) (
    input  wire       clk,
    input  wire       rst_n,
    input  wire [7:0] ui_in,
    input  wire       comp_in,       // comparator output, captured into the DAC flop on fs_tick (D74)
    input  wire       bias_ok,       // C6 bias good, active high, asynchronous (D85)
    output wire [7:0] uo_out,
    output wire [7:0] uio_out,
    // analog control, all active high
    output wire       fs_clk,
    output wire       rst_analog,
    output wire       sys_swap,
    output wire       ota_chop_phase,
    output wire       short_o,
    output wire       order_o,
    output wire       boost_o,
    output wire [2:0] trim_o,
    output wire       y_force,
    output wire       bit_valid,
    output wire       y_dac
);
    // reset: async assert, sync release
    reg r1, rs;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin r1 <= 1'b0; rs <= 1'b0; end
        else        begin r1 <= 1'b1; rs <= r1;   end
    end
    // input synchronisers (2 FF) for cfg_*, rd
    reg [1:0] sck, sdat, sld, srd, sbias;
    reg       rd_p;
    always @(posedge clk or negedge rs) begin
        if (!rs) begin sck <= 2'd0; sdat <= 2'd0; sld <= 2'd0; srd <= 2'd0; sbias <= 2'd0; rd_p <= 1'b0; end
        else begin
            sck <= {sck[0], ui_in[4]}; sdat <= {sdat[0], ui_in[5]};
            sld <= {sld[0], ui_in[6]}; srd  <= {srd[0],  ui_in[3]};
            rd_p <= srd[1];
            sbias <= {sbias[0], bias_ok};
        end
    end
    wire rd_rise = srd[1] & ~rd_p;

    wire        fs_tick, latch, load, boot, inv_pair, acc_clear;
    wire        boost_n, boost_a;
    wire        cfg_change, sys_en_n, ota_en_n, cfg_pending;
    wire [13:0] act;
    wire        rl_n;
    wire [7:0]  slot_ctr;
    wire        y, ovl_prev;
    wire [31:0] hold_acc1, hold_acc2;
    wire [15:0] hold_tag;
    wire        hold_boost, frame_ready, overrun;
    wire [2:0]  hold_trim;

    c9_fsdiv u_div (.clk(clk), .rst_n(rs), .div_code(act[9:7]), .fs_tick(fs_tick), .bit_clk(fs_clk));

    c9_cfg u_cfg (.clk(clk), .rst_n(rs), .cfg_clk_s(sck[1]), .cfg_dat_s(sdat[1]), .cfg_ld_s(sld[1]),
                  .latch(latch), .act(act), .change(cfg_change), .boost_n(boost_n), .boost_a(boost_a), .rl_n(rl_n), .sys_en_n(sys_en_n), .ota_en_n(ota_en_n),
                  .cfg_pending(cfg_pending));

    c9_seq #(.PW_BITS(PW_BITS), .BIAS_BITS(BIAS_BITS), .OVL_R(OVL_R)) u_seq (.clk(clk), .rst_n(rs), .fs_tick(fs_tick), .comp_in(comp_in),
                  .n_code(act[11:10]), .sys_en_n(sys_en_n), .ota_en_n(ota_en_n), .cfg_change(cfg_change), .boost_n(boost_n), .boost_a(boost_a), .rl_n(rl_n), .bias_ok_s(sbias[1]), .order2(act[12]), .ovl_prev(ovl_prev),
                  .latch(latch), .load(load), .boot(boot), .inv_pair(inv_pair), .slot_ctr(slot_ctr),
                  .rst_analog(rst_analog), .sys_swap(sys_swap), .ota_chop(ota_chop_phase), .y_force(y_force),
                  .bit_valid(bit_valid), .acc_clear(acc_clear), .y_dac(y));
    assign y_dac = y;

    // tag word: chop (= the sys_swap flop), order, n_code, sys_en, ota_en, short, invalid, frame_ctr
    wire [15:0] tag_in = {sys_swap, act[12], act[11:10], act[6], act[5], act[4], inv_pair | ovl_prev, slot_ctr};

    c9_dec u_dec (.clk(clk), .rst_n(rs), .fs_tick(fs_tick), .acc_clear(acc_clear), .bit_valid(bit_valid), .y(y),
                  .load(load), .tag_in(tag_in), .boost_in(act[3]), .trim_in(act[2:0]), .rd_rise(rd_rise),
                  .hold_acc1(hold_acc1), .hold_acc2(hold_acc2), .hold_tag(hold_tag), .hold_boost(hold_boost),
                  .hold_trim(hold_trim), .frame_ready(frame_ready), .overrun(overrun));

    wire [15:0] status = {frame_ready, overrun, cfg_pending, hold_boost, hold_trim, ovl_prev, hold_tag[7:0]};   // CL-60 (D123 item 5): status[8] = own overload flag of the hold frame (ovl_prev is loaded on the same edge as the hold register)
    wire [7:0]  dbg_hi = {hold_tag[8], ota_chop_phase, sys_swap, rst_analog, fs_clk, frame_ready,
                          bit_valid, y & bit_valid};

    c9_rdbus u_bus (.clk(clk), .rst_n(rs), .addr_i(ui_in[2:0]), .dbg_i(ui_in[7]), .hold_acc1(hold_acc1),
                    .hold_acc2(hold_acc2), .hold_tag(hold_tag), .status(status), .dbg_hi(dbg_hi),
                    .uo_out(uo_out), .uio_out(uio_out));

    assign short_o = act[4];
    assign order_o = act[12];
    assign boost_o = act[3];
    assign trim_o  = act[2:0];
`ifdef FORMAL
    // F25 (D116): the invalid bit loaded into the hold register is inv_pair | ovl_prev of the edge before the load
    reg f_one = 1'b0, f_pq = 1'b0, f_pl = 1'b0, f_pi = 1'b0, f_ok = 1'b0, f_ph = 1'b0, f_p8 = 1'b0, f_pd = 1'b0;
    always @(posedge clk) begin
        f_ok <= rs; f_ph <= hold_tag[8]; f_pl <= load & fs_tick; f_pi <= inv_pair | ovl_prev;
        if (f_ok && rs && f_pl) assert (hold_tag[8] == f_pi);
        if (f_ok && rs && !f_pl) assert (hold_tag[8] == f_ph);
        // F27 (CL-60): status[8] (own overload flag of the hold frame) changes only on a load edge and always equals ovl_prev
        f_p8 <= status[8]; f_pd <= load;
        assert (status[8] == ovl_prev);
        // F36 (D156): config bit 13 (rl) resets to 0 (today's behaviour); f_pq = rs one clk ago; the check runs from the first clk after rs was low (f_one: not before the first clk)
        f_pq <= rs; f_one <= 1'b1;
`ifndef FORMAL_RL1   // the RL1 black-box mode resets bit 13 to 1 on purpose
        if (f_one && !f_pq) assert (!act[13]);
`endif
        if (f_ok && rs && !f_pd) assert (status[8] == f_p8);
    end
`endif
    // boot / acc_clear used internally only
    wire _unused = &{1'b0, boot, act[13]};   // act[13] (rl) reaches c9_seq as rl_n (act_n[13]); the registered bit itself is not used
endmodule
