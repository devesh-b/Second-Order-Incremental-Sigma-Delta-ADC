`timescale 1ns/1ps
// tb_cz_test.v: self-checking bench for cz_test (prestage). Plusargs: +seed=N +STOP_ON_ERR +BAD_WIRE (tst pins also drive cfg pins: must FAIL)
// Output: "CHECKS=n ERRORS=m" then TB_PASS / TB_FAIL.
`define ERR(m) begin errs = errs + 1; if (errs <= 30) begin $write("ERR t=%0t: ", $time); $display m ; end end
`define CHK(c, m) begin checks = checks + 1; if (!(c)) `ERR(m) end
module tb_cz_test;
  localparam real THC = 10.417;
  localparam KK = 8;
  integer errs = 0, checks = 0, seed = 1, i, j, n;
  reg bad_wire = 0;
  reg clk = 0; always #(THC) clk = ~clk;
  reg rst_n = 0, tck = 0, tdat = 0, tld = 0, bias_ok = 1, y_raw = 0, ring_div = 0, ovl = 0;
  reg cfg_ck = 0, cfg_dat = 0, cfg_ld = 0, comp = 0;
  wire y_pin, ring_en; wire [2:0] a0, a1; wire [15:0] q;
  cz_test #(.TOG_K(KK)) dut (.clk(clk), .rst_n(rst_n), .tst_clk(tck), .tst_dat(tdat), .tst_ld(tld), .bias_ok(bias_ok),
     .y_raw(y_raw), .ring_div(ring_div), .ovl_flag(ovl), .y_pin(y_pin), .amon0_sel_o(a0), .amon1_sel_o(a1), .ring_en_o(ring_en), .tst_q(q));
  // real recorded C9 for the separation test
  wire [7:0] uo, uio;
  wire cc = cfg_ck | (bad_wire & tck), cd = bad_wire ? tdat : cfg_dat, cl = cfg_ld;   // BAD_WIRE shares only clk and data (the hazard in dft analysis 2.0)
  sd_adc_c9 #(.PW_BITS(8), .BIAS_BITS(2)) u_c9 (.clk(clk), .rst_n(rst_n), .ui_in({1'b0, cl, cd, cc, 1'b0, 3'd0}), .comp_in(comp),
    .bias_ok(1'b1), .uo_out(uo), .uio_out(uio), .fs_clk(), .rst_analog(), .sys_swap(), .ota_chop_phase(), .short_o(), .order_o(),
    .boost_o(), .trim_o(), .y_force(), .bit_valid(), .y_dac());
  always @(posedge clk) comp <= $random(seed);
  function integer rnd(input integer m); begin rnd = {$random(seed)} % m; end endfunction
  task cl_n(input integer k); begin repeat (k) @(posedge clk); #1; end endtask
  task half; begin cl_n(4 + rnd(4)); end endtask
  // one tst_clk pulse with data d; sample y_pin before the rising edge into smp
  reg smp;
  task shift1(input d); begin tdat = d; half; smp = y_pin; tck = 1; cl_n(2); tdat = ~d; half; tck = 0; end endtask   // data changes 2 clk after the edge (hold skew)
  task tld_p; begin half; tld = 1; half; tld = 0; half; end endtask
  task tld_chk(input [15:0] e); begin half; tld = 1; half; `CHK(q == e, ("ld must act on the RISING edge: q=%h want %h while tst_ld high", q, e)) tld = 0; half; end endtask
  task wr(input [15:0] w); integer b; begin for (b = 15; b >= 0; b = b - 1) shift1(w[b]); tld_chk(w); cl_n(3); end endtask
  // clk/6 write: SPI mode 0, data changes on the tst_clk fall, tst_clk 3 clk high / 3 clk low, ld 3 clk high
  task fwr(input [15:0] w); integer b; begin
    for (b = 15; b >= 0; b = b - 1) begin tck = 0; tdat = w[b]; cl_n(3); tck = 1; cl_n(3); end
    tck = 0; cl_n(3); tld = 1; cl_n(3); tld = 0; cl_n(3); end endtask
  task shift_nl(input [15:0] w); integer b; begin for (b = 15; b >= 0; b = b - 1) shift1(w[b]); cl_n(3); end endtask
  task chaos; begin y_raw = $random(seed); ring_div = $random(seed); ovl = $random(seed); end endtask
  reg [15:0] W, P1, P2; reg [31:0] pat; reg [31:0] got; reg gate; integer tg, ly;
  reg ylast;
  initial begin
    if (!$value$plusargs("seed=%d", seed)) seed = 1;
    if ($test$plusargs("BAD_WIRE")) bad_wire = 1;
    // ---- T1 reset / default
    #50; rst_n = 0; cl_n(3); chaos;
    `CHK(q == 16'd0 && a0 == 0 && a1 == 0 && ring_en == 0, ("reset: q=%h a0=%0d a1=%0d r=%b", q, a0, a1, ring_en))
    rst_n = 1; cl_n(6);
    for (i = 0; i < 40; i = i + 1) begin chaos; #3; `CHK(y_pin == y_raw, ("default: y_pin %b != y_raw %b", y_pin, y_raw)) end
    // ---- T2 write / decode / gating-enabled outputs, random words
    for (n = 0; n < 24; n = n + 1) begin
      W = {$random(seed)}; wr(W);
      `CHK(q == W, ("write: q=%h want %h", q, W))
      chaos; #3;
      case (W[2:0])
        3'd1: `CHK(y_pin == q_msb(1'b0), ("tsel1 mux"))   // checked fully in T4
        3'd3: `CHK(y_pin == ring_div, ("tsel3: y_pin %b ring_div %b", y_pin, ring_div))
        3'd4: `CHK(y_pin == ovl, ("tsel4: y_pin %b ovl %b", y_pin, ovl))
        3'd2: ;
        default: `CHK(y_pin == y_raw, ("tsel%0d: y_pin %b y_raw %b", W[2:0], y_pin, y_raw))
      endcase
      `CHK(a0 == W[5:3] && a1 == W[8:6] && ring_en == W[9], ("enables: %b %b %b vs W=%h", a0, a1, ring_en, W))
      // shift without load must not change the active register; ld alone loads what was shifted
      P1 = {$random(seed)}; for (j = 15; j >= 0; j = j - 1) shift1(P1[j]);
      cl_n(3); `CHK(q == W, ("shift w/o ld changed q: %h vs %h", q, W))
      tld_chk(P1); cl_n(3); `CHK(q == P1, ("ld after shift: q=%h want %h", q, P1))
    end
    // ---- T3 tsel 2 toggle: exactly 16 transitions in 16 half periods
    wr(16'h0002); cl_n(5); tg = 0; ylast = y_pin;
    repeat (16 * (1 << (KK-1))) begin @(posedge clk); #1; if (y_pin !== ylast) tg = tg + 1; ylast = y_pin; end
    `CHK(tg == 16, ("tsel2: %0d transitions, want 16", tg))
    // ---- T4 loopback readback: bits 0..15 = W (MSB first), 16..31 = the 16 bits pushed in meanwhile
    for (n = 0; n < 6; n = n + 1) begin
      W = {$random(seed)}; W[2:0] = 3'd1; wr(W); pat = {$random(seed)};
      for (j = 0; j < 32; j = j + 1) begin shift1(pat[31 - j]); got[31 - j] = smp; end
      `CHK(got[31:16] == W, ("loopback readback: %h want %h", got[31:16], W))
      `CHK(got[15:0] == pat[31:16], ("loopback echo of tst_dat: %h want %h", got[15:0], pat[31:16]))
    end
    // ---- T5 gating: all enables set; bias_ok drops (immediate), returns (>= 2 clk), rst release (3 clk)
    wr(16'h03F8); cl_n(4);
    `CHK(a0 == 7 && a1 == 7 && ring_en == 1, ("gate on: %0d %0d %b", a0, a1, ring_en))
    bias_ok = 0; #1; `CHK(a0 == 0 && a1 == 0 && ring_en == 0, ("bias_ok low must disable at once"))
    cl_n(5); `CHK(a0 == 0 && ring_en == 0, ("still off"))
    @(negedge clk); bias_ok = 1; @(posedge clk); #1; `CHK(a0 == 0 && a1 == 0 && ring_en == 0, ("bias_ok back: enables 1 clk later must be off"))
    @(posedge clk); #1; `CHK(a0 == 7 && a1 == 7 && ring_en == 1, ("bias_ok back +2 clk: enables on"))
    // reset release with a forced-undefined (all ones) register, as at power-up
    rst_n = 0; #1; `CHK(q == 0 && a0 == 0 && ring_en == 0, ("rst_n low: q=%h", q))
    cl_n(3); @(negedge clk); rst_n = 1; dut.act = 16'hFFFF;     // "flops came up as ones"
    #1; `CHK(a0 == 0 && a1 == 0 && ring_en == 0, ("power-up ones, t0"))
    @(posedge clk); #1; `CHK(q == 16'd0 && a0 == 0 && ring_en == 0, ("sync reset release: still in reset 1 clk after rst_n rises, q=%h", q))
    @(posedge clk); #1; `CHK(q == 16'd0 && a0 == 0 && ring_en == 0, ("sync reset release: still in reset 2 clk after rst_n rises, q=%h", q))
    dut.act = 16'hFFFF;                                          // flops are out of reset now, again "ones"
    @(posedge clk); #1; `CHK(a0 == 0 && a1 == 0 && ring_en == 0, ("power-up ones, +1 clk after reset exit"))
    @(posedge clk); #1; `CHK(a0 == 0 && a1 == 0 && ring_en == 0, ("power-up ones, +2 clk: rst_rel still 0 although bias_s is 1"))
    @(posedge clk); #1; `CHK(a0 == 7 && a1 == 7 && ring_en == 1, ("power-up ones, +3 clk: enabled"))
    dut.act = 16'd0;
    // ---- T6 async reset mid-operation clears everything, no clock needed
    wr(16'hFFFF); `CHK(q == 16'hFFFF, ("pre-reset write"))
    #3 rst_n = 0; #1; `CHK(q == 16'd0, ("async reset: q=%h", q)) rst_n = 1; cl_n(6);
    `CHK(q == 16'd0 && a0 == 0, ("after reset release"))
    // reset clears the shift register too: a bare load gives 0
    wr(16'hABCD); rst_n = 0; #5; rst_n = 1; cl_n(6); tld_p; cl_n(3); `CHK(q == 16'd0, ("bare ld after reset: q=%h", q))
    // ---- T8 exact latency (C2): tst_* changes at posedge+1, so rise at P0+1 is first seen by the clk edge P1
    rst_n = 0; cl_n(3); rst_n = 1; cl_n(8);
    for (n = 0; n < 4; n = n + 1) begin
      W = 16'h5A3C; wr(W); cl_n(4);
      // data changes exactly 1 clk after the tst_clk rise: the bit that lands is the one before the change
      tdat = n[0]; tck = 1; cl_n(1); tdat = ~n[0]; cl_n(1);
      `CHK(dut.shift == W, ("lat: shift changed before 3 clk after tst_clk rise: %h", dut.shift))
      cl_n(1); `CHK(dut.shift == {W[14:0], n[0]}, ("lat: data change 1 clk after the rise must not decide the bit: shift %h want %h", dut.shift, {W[14:0], n[0]}))
      tck = 0; cl_n(6);
      // data changes together with the rise (no setup): the new value is what lands
      W = 16'h5A3C; wr(W); cl_n(4);
      tdat = n[0]; cl_n(2); tck = 1; tdat = ~n[0]; cl_n(2);
      `CHK(dut.shift == W, ("lat2: shift changed early: %h", dut.shift))
      cl_n(1); `CHK(dut.shift == {W[14:0], ~n[0]}, ("lat2: bit sampled at 1st clk edge after the rise: shift %h want %h", dut.shift, {W[14:0], ~n[0]}))
      tck = 0; cl_n(6);
      // load: act changes exactly 3 clk after the tst_ld rise
      W = {$random(seed)}; W[2:0] = 3'd0; wr(W); P1 = {$random(seed)} ^ W; P1[2:0] = 3'd0; if (P1 == W) P1 = P1 ^ 16'h0400;
      shift_nl(P1); cl_n(4);
      tld = 1; cl_n(1); `CHK(q == W, ("lat3: act changed 1 clk after tst_ld rise")) cl_n(1); `CHK(q == W, ("lat3: act changed 2 clk after tst_ld rise: %h", q))
      cl_n(1); `CHK(q == P1, ("lat3: act not loaded 3 clk after tst_ld rise: %h want %h", q, P1)) tld = 0; cl_n(6);
    end
    // ---- T9 C1: tst_ld held high while shifting must not load (edge, not level); the load comes with the rising edge
    for (n = 0; n < 3; n = n + 1) begin
      W = {$random(seed)}; W[2:0] = 3'd0; wr(W); P1 = {$random(seed)}; P1[2:0] = 3'd0; if (P1 == W) P1 = P1 ^ 16'h0400;
      cl_n(4); tld = 1; cl_n(8); `CHK(q == W, ("C1: act changed by ld high alone: %h", q))
      for (j = 15; j >= 0; j = j - 1) begin shift1(P1[j]); `CHK(q == W, ("C1: act changed while shifting with tst_ld high: %h want %h", q, W)) end
      cl_n(4); `CHK(q == W && dut.shift == P1, ("C1: after 16 shifts with ld high q=%h shift=%h", q, dut.shift))
      tld = 0; cl_n(8); `CHK(q == W, ("C1: act changed on ld falling edge: %h", q))
      tld = 1; cl_n(8); `CHK(q == P1, ("C1: rising edge must load the shifted word: %h want %h", q, P1)) tld = 0; cl_n(6);
    end
    // ---- T10 C5: shift and load at the stated maximum rate, clk/6 (3 clk high / 3 clk low)
    for (n = 0; n < 8; n = n + 1) begin
      W = {$random(seed)}; fwr(W); `CHK(q == W, ("clk/6 write: q=%h want %h", q, W))
      P1 = {$random(seed)}; W[2:0] = 3'd1; fwr(W); chaos; #3; `CHK(y_pin == dut.shift[15] && q == W, ("clk/6 loopback write"))
    end
    // ---- T11 C6: directed sweep of all 8 tsel codes, both values of every source and of shift[15]
    rst_n = 0; cl_n(3); rst_n = 1; cl_n(8);
    for (n = 0; n < 16; n = n + 1) begin
      W = {n[3], 12'h000, n[2:0] + 3'd0}; W[2:0] = n[2:0]; W[15] = n[3]; wr(W);
      for (j = 0; j < 8; j = j + 1) begin
        y_raw = j[0]; ring_div = j[1]; ovl = j[2]; #3;
        case (n[2:0])
          3'd1: `CHK(y_pin == n[3], ("sweep tsel1 b15=%b: y_pin %b", n[3], y_pin))
          3'd2: `CHK(y_pin == dut.cnt[KK-1], ("sweep tsel2"))
          3'd3: `CHK(y_pin == ring_div, ("sweep tsel3 j=%0d: y_pin %b", j, y_pin))
          3'd4: `CHK(y_pin == ovl, ("sweep tsel4 j=%0d: y_pin %b", j, y_pin))
          default: `CHK(y_pin == y_raw, ("sweep tsel%0d j=%0d: y_pin %b want y_raw %b", n[2:0], j, y_pin, y_raw))
        endcase
        `CHK(a0 == 0 && a1 == 0 && ring_en == 0, ("sweep: enables must stay off"))
      end
    end
    // ---- T12 C3: counter recorded unless tsel == 2; phase after reset is exact
    rst_n = 0; cl_n(3); rst_n = 1; cl_n(8);
    cl_n(600); `CHK(dut.cnt == 0, ("cnt must stay 0 with tsel 0: %h", dut.cnt))
    for (n = 0; n < 8; n = n + 1) if (n != 2) begin
      W = {13'd0, n[2:0]}; wr(W); cl_n(300); `CHK(dut.cnt == 0, ("cnt must be recorded with tsel %0d: %h", n, dut.cnt))
    end
    wr(16'h0000); cl_n(4); shift_nl(16'h0002); cl_n(4);
    tld = 1; cl_n(3); tld = 0;                      // act loads at this edge E (3 clk after the rise); cnt first counts at E+1
    `CHK(q == 16'h0002 && y_pin == 1'b0, ("phase: at E y_pin %b q=%h", y_pin, q))
    for (j = 1; j <= 600; j = j + 1) begin
      cl_n(1); `CHK(y_pin == (((j % 256) >= 128) ? 1'b1 : 1'b0), ("phase: y_pin %b wrong at E+%0d", y_pin, j))
    end
    wr(16'h0000); cl_n(2); tg = dut.cnt; cl_n(300); `CHK(dut.cnt == tg[7:0], ("cnt not recorded after leaving tsel 2: %h vs %h", dut.cnt, tg[7:0]))
    // ---- T7 separation: a bare cfg_ld after a test write must not change the C9 config
    rst_n = 0; cl_n(3); rst_n = 1; cl_n(20);
    cfg_ld = 1; cl_n(6); cfg_ld = 0; cl_n(6); P1 = u_c9.u_cfg.shadow;      // baseline (bare ld, nothing shifted into C9)
    rst_n = 0; cl_n(3); rst_n = 1; cl_n(20);
    W = {$random(seed)} | 16'hC0DE; wr(W);
    `CHK(q == W, ("T7 test write"))
    cfg_ld = 1; cl_n(6); cfg_ld = 0; cl_n(6);
    `CHK(u_c9.u_cfg.shadow[13:0] == P1[13:0], ("SEPARATION: C9 shadow %h changed from baseline %h after test write", u_c9.u_cfg.shadow, P1))
    `CHK(u_c9.u_cfg.shift == 16'd0, ("SEPARATION: C9 shift register holds %h", u_c9.u_cfg.shift))
    $display("CHECKS=%0d ERRORS=%0d", checks, errs);
    if (errs == 0) $display("TB_PASS"); else $display("TB_FAIL");
    $finish;
  end
  function q_msb(input x); begin q_msb = dut.shift[15]; end endfunction
  always @(posedge clk) if (errs > 0 && $test$plusargs("STOP_ON_ERR")) begin $display("CHECKS=%0d ERRORS=%0d", checks, errs); $display("TB_FAIL"); $finish; end
  initial begin #200000000; $display("TB_FAIL timeout"); $finish; end
endmodule
