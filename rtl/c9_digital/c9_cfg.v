// C9 serial config: shift register, shadow, active, cfg_pending (SPEC 3.7a d, 3.8a).
// Inputs cfg_clk / cfg_dat / cfg_ld are already synchronised to clk.
module c9_cfg (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        cfg_clk_s,
    input  wire        cfg_dat_s,
    input  wire        cfg_ld_s,
    input  wire        latch,      // shadow -> active this edge (even-slot start)
    output reg  [13:0] act,        // {rl, order, n_code[1:0], fs_div[2:0], sys_en, ota_en, short, boost, trim[2:0]}
    output wire        change,     // effective change shadow != active (uses pre-edge shadow)
    output wire        boost_n,    // O1: boost as it will be after this edge / before it
    output wire        boost_a,
    output wire        rl_n,       // D156: config bit 13 as it will be after this edge ("4 always" analog reset window)
    output wire        sys_en_n,   // sys_en / ota_en as they will be after this edge
    output wire        ota_en_n,
    output reg         cfg_pending
);
`ifdef FORMAL_RL1
    localparam        RL_RST  = 1'b1;     // formal run RL1 only (never in the build): the bit is 1 from reset and every write carries 1 (see the assume below)
`else
    localparam        RL_RST  = 1'b0;     // D156: reset value 0 = today's behaviour
`endif
    localparam [13:0] RST_CFG = {RL_RST, 1'b1, 2'd3, 3'd1, 1'b1, 1'b1, 1'b0, 1'b0, 3'd4};
    // bits 15:14 of the shift register are the reserved field, ignored by design (bit 13 = rl, D156)
    /* verilator lint_off UNUSEDSIGNAL */
    reg [15:0] shift;
    /* verilator lint_on UNUSEDSIGNAL */
    reg [13:0] shadow;
    reg        ck_p, ld_p;
    wire       ck_rise = cfg_clk_s & ~ck_p;
    wire       ld_rise = cfg_ld_s  & ~ld_p;
    wire [2:0] fsd_raw = shift[9:7];
    wire [2:0] fsd_nrm = (fsd_raw > 3'd4) ? 3'd1 : fsd_raw;   // CL-16
    wire [13:0] shift_eff = {shift[13:10], fsd_nrm, shift[6:0]};
    wire [13:0] shadow_n = ld_rise ? shift_eff : shadow;
    wire [13:0] act_n    = latch ? shadow : act;               // old shadow: a write on the edge goes to the next pair
    assign change   = (shadow != act);
`ifdef FORMAL
    // F37 (D156): rl_n is the config bit 13 of the NEXT active value: the shadow bit on the latch edge, the active bit otherwise
    // (catches rl taken from the old active register = one pair late; the black-box and F29/F35 properties use rl_n itself)
    always @(posedge clk) if (rst_n) begin
        if (latch) assert (rl_n == shadow[13]);
        else       assert (rl_n == act[13]);
    end
`endif
`ifdef FORMAL_RL0
    always @(posedge clk) assume (!(ld_rise && shift[13]));         // formal run RL0 (never in the build): the bit is never written 1
`endif
`ifdef FORMAL_RL1
    always @(posedge clk) assume (!ld_rise || shift[13]);          // formal run RL1: every write carries 1 (reset value 1 above), so rl = 1 always
`endif
    assign boost_n  = act_n[3];
    assign boost_a  = act[3];
    assign rl_n     = act_n[13];
    assign sys_en_n = act_n[6];
    assign ota_en_n = act_n[5];
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            shift <= 16'd0; shadow <= RST_CFG; act <= RST_CFG;
            ck_p <= 1'b0; ld_p <= 1'b0; cfg_pending <= 1'b0;
        end else begin
            ck_p <= cfg_clk_s; ld_p <= cfg_ld_s;
            if (ld_rise)       shift <= 16'd0;                 // CL-18
            else if (ck_rise)  shift <= {shift[14:0], cfg_dat_s};
            shadow      <= shadow_n;
            act         <= act_n;
            cfg_pending <= (shadow_n != act_n);                 // post-latch (CL-24)
        end
    end
endmodule
