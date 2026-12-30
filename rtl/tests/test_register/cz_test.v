// cz_test (A-10 / U4 / P20, phase 1 prestage 2026-12-28): digital test register + output mux for the cz wrapper.
// Sits beside cz_bus8 / cz_spi, OUTSIDE the hardened C9 macro. Own pins tst_clk / tst_dat / tst_ld (never cfg_*).
// PRESTAGED ONLY: not under design/. Bit map = PROPOSAL, see BITMAP.md.
//
// 16-bit shift register (MSB first, tst_clk rising edge) + 16-bit active register (loaded on tst_ld rising edge).
// Everything reset to 0: reset asserts async with rst_n and releases synchronously (r1/rs pair copied from c9_core.v:28-31, D130 C4).
// Inputs tst_* are 2-FF synchronised to clk (same scheme as c9_cfg), so clk must run. Protocol = SPI mode 0: tst_dat set up before the
// tst_clk rising edge and held >= 2 clk after it (RTL samples it at the 1st clk edge after the rise; 2 clk = silicon margin). Latency
// tst_clk / tst_ld rise -> shift / act changes: exactly 3 clk. Max tst_clk rate clk/6 (3 clk high, 3 clk low), tested.
// cnt runs only while tsel == 2 (recorded otherwise, D130 C3). Power-up before the first rst_n: safety relies on bias_ok low (clk running) or rst_n asserted first (D130 C7).
//   act[2:0]   tsel   0 y_raw (default, bit-exact pass-through)  1 loopback = shift-register MSB (serial echo of tst_dat
//                     after 16 tst_clk)  2 clk/2^TOG_K toggle  3 ring_div (ring divider, from the future ring)
//                     4 ovl_flag (frame overload flag)  5..7 reserved -> y_raw
//   act[5:3]   amon0_sel  code 0 = all switches open   act[8:6] amon1_sel   act[9] ring_en   act[15:10] reserved (stored)
// Analog enables (amon0_sel_o, amon1_sel_o, ring_en_o) = field AND gate_ok, gate_ok = bias_ok & bias_s & rst_rel.
//   bias_s  : bias_ok synchronised (2 FF, async reset 0) so a rising bias_ok releases the enables >= 2 clk later;
//   rst_rel : 3-FF chain started after the synchronised reset release (one clk later than bias_s, so it is a separate term) = "released reset"; a falling bias_ok or rst_n disables at once (no clock needed).
//   The flops leave reset 2 clk after rst_n rises (r1, rs), so the enables are first possible 5 clk after rst_n rises.
module cz_test #(parameter TOG_K = 8) (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        tst_clk,
    input  wire        tst_dat,
    input  wire        tst_ld,
    input  wire        bias_ok,
    input  wire        y_raw,
    input  wire        ring_div,
    input  wire        ovl_flag,
    output wire        y_pin,          // goes to the shared y_raw output pin
    output wire [2:0]  amon0_sel_o,
    output wire [2:0]  amon1_sel_o,
    output wire        ring_en_o,
    output wire [15:0] tst_q           // active register (readback for the bench / bring-up)
);
    reg [15:0] shift, act;
    reg        ck1, ck2, ck_p, dt1, dt2, ld1, ld2, ld_p;
    reg        bs1, bs2, rr1, rr2, rr3;
    reg [TOG_K-1:0] cnt;
    wire [2:0] tsel = act[2:0];
    wire ck_rise = ck2 & ~ck_p;
    wire ld_rise = ld2 & ~ld_p;

    // reset: async assert, sync release (as c9_core.v)
    reg r1, rs;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin r1 <= 1'b0; rs <= 1'b0; end
        else        begin r1 <= 1'b1; rs <= r1;   end
    end
    wire rsq = rs;

    always @(posedge clk or negedge rsq) begin
        if (!rsq) begin
            shift <= 16'd0; act <= 16'd0;
            ck1 <= 1'b0; ck2 <= 1'b0; ck_p <= 1'b0; dt1 <= 1'b0; dt2 <= 1'b0; ld1 <= 1'b0; ld2 <= 1'b0; ld_p <= 1'b0;
            bs1 <= 1'b0; bs2 <= 1'b0; rr1 <= 1'b0; rr2 <= 1'b0; rr3 <= 1'b0; cnt <= {TOG_K{1'b0}};
        end else begin
            ck1 <= tst_clk; ck2 <= ck1; ck_p <= ck2;
            dt1 <= tst_dat; dt2 <= dt1;
            ld1 <= tst_ld;  ld2 <= ld1; ld_p <= ld2;
            bs1 <= bias_ok; bs2 <= bs1;
            rr1 <= 1'b1;    rr2 <= rr1; rr3 <= rr2;
            if (tsel == 3'd2) cnt <= cnt + 1'b1;
            if (ck_rise) shift <= {shift[14:0], dt2};
            if (ld_rise) act   <= shift;
        end
    end

    assign y_pin = (tsel == 3'd1) ? shift[15] :
                   (tsel == 3'd2) ? cnt[TOG_K-1] :
                   (tsel == 3'd3) ? ring_div :
                   (tsel == 3'd4) ? ovl_flag : y_raw;

    wire gate_ok = bias_ok & bs2 & rr3;
    assign amon0_sel_o = act[5:3] & {3{gate_ok}};
    assign amon1_sel_o = act[8:6] & {3{gate_ok}};
    assign ring_en_o   = act[9] & gate_ok;
    assign tst_q       = act;
endmodule
