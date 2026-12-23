//============================================================================
//
//  tms9927.sv - TI TMS9927 video timer / controller (= SMC CRT5027), non-interlaced
//  Copyright (C) 2026 Rodimus
//  SPDX-License-Identifier: MIT
//  Written from the TI data manual (TMS9927 / TMS9937 Single-Chip Video Timers / Controllers, June 1982).
//
//  ce    one pulse per character clock (DCC). H, sync, blank and cursor outputs change on it.
//  wr / rd   one-clock strobes (end of /DS with CS); a = S3..S0. Commands act on either strobe.
//  rst   power-on: registers 0, chain held (the real chip has no reset pin).
//  hbl / vbl   the two halves of bl, same skew (not pins of the real chip).
//
//  A scan starts at the leading edge of HSYN; VSYN covers scans 0-2; the display starts in scan R5.
//  RESET holds the chain at the top left of the page; START releases it one scan later.
//  Not implemented: interlace (register 1 bit 7 is ignored), self-load (0111 / 1111 do nothing).
//
//============================================================================

module tms9927
(
    input  logic       clk,
    input  logic       rst,
    input  logic       ce,

    input  logic       wr,
    input  logic       rd,
    input  logic [3:0] a,
    input  logic [7:0] din,
    output logic [7:0] dout,

    output logic [7:0] h,
    output logic [5:0] dr,
    output logic [3:0] r,
    output logic       hsyn,
    output logic       vsyn,
    output logic       csyn_n,
    output logic       bl,
    output logic       crv,
    output logic       hbl,
    output logic       vbl
);

logic [7:0] r0, r4, r5, r7;
logic [6:0] r1, r2;
logic [7:0] r3;
logic [5:0] last, r8;

wire [5:0] rows_m1  = r3[5:0];
wire [5:0] last_inc = last >= rows_m1 ? 6'd0 : last + 6'd1;

always_comb begin
    case (a)
        4'h8:    dout = {2'b00, r8};
        4'h9:    dout = r7;
        default: dout = 8'hFF;
    endcase
end

logic held, rel;
wire  stb = wr | rd;

always_ff @(posedge clk) begin
    if (rst) begin
        {r0, r1, r2, r3, r4, r5, r7} <= '0;
        last <= '0;
        r8   <= '0;
    end
    else begin
        if (wr) case (a)
            4'h0: r0   <= din;
            4'h1: r1   <= din[6:0];
            4'h2: r2   <= din[6:0];
            4'h3: r3   <= din;
            4'h4: r4   <= din;
            4'h5: r5   <= din;
            4'h6: last <= din[5:0];
            4'hC: r7   <= din;
            4'hD: r8   <= din[5:0];
            default: ;
        endcase
        if (stb && a == 4'hB) last <= last_inc;
    end
end

logic [7:0] cpr;
always_comb begin
    case (r2[2:0])
        3'd0: cpr = 8'd20;
        3'd1: cpr = 8'd32;
        3'd2: cpr = 8'd40;
        3'd3: cpr = 8'd64;
        3'd4: cpr = 8'd72;
        3'd5: cpr = 8'd80;
        3'd6: cpr = 8'd96;
        3'd7: cpr = 8'd132;
    endcase
end

wire [8:0] htot   = {1'b0, r0} + 9'd1;
wire [8:0] hs_sum = {1'b0, cpr} + {6'd0, r1[2:0]};
wire [8:0] hs_at  = hs_sum >= htot ? hs_sum - htot : hs_sum;
wire [9:0] vtot   = {1'b0, r4, 1'b0} + 10'd256;

logic [7:0] rel_cnt;
logic [8:0] ph;
logic [9:0] vline;
logic [5:0] row;
logic       hs_seen, vact;

wire  [7:0] h_nx  = h >= r0 ? 8'd0 : h + 8'd1;
wire        tick  = {1'b0, h_nx} == hs_at;
wire  [9:0] v_nx  = vline >= vtot - 10'd1 ? 10'd0 : vline + 10'd1;

always_ff @(posedge clk) begin
    if (ce) begin
        if (rel) begin
            rel_cnt <= rel_cnt + 8'd1;
            if (rel_cnt == r0) begin
                rel  <= 1'b0;
                held <= 1'b0;
            end
        end
        if (!held) begin
            h  <= h_nx;
            ph <= ph + 9'd1;
            if (tick) begin
                ph      <= 9'd0;
                hs_seen <= 1'b1;
                vline   <= v_nx;
                if (v_nx == {2'b00, r5}) begin
                    vact <= 1'b1;
                    r    <= 4'd0;
                    row  <= 6'd0;
                    dr   <= last_inc;
                end
                else if (vact) begin
                    if (r != r2[6:3]) r <= r + 4'd1;
                    else begin
                        r <= 4'd0;
                        if (row == rows_m1) vact <= 1'b0;
                        else begin
                            row <= row + 6'd1;
                            dr  <= dr >= rows_m1 ? 6'd0 : dr + 6'd1;
                        end
                    end
                end
            end
        end
    end
    if (held) begin
        h       <= 8'd0;
        ph      <= 9'd0;
        hs_seen <= 1'b0;
        vline   <= {2'b00, r5};
        vact    <= 1'b1;
        r       <= 4'd0;
        row     <= 6'd0;
        dr      <= last_inc;
    end
    if (stb && (a == 4'hA || a == 4'h7)) begin
        held <= 1'b1;
        rel  <= 1'b0;
    end
    if (stb && a == 4'hE && held) begin
        rel     <= 1'b1;
        rel_cnt <= 8'd0;
    end
    if (rst) begin
        held <= 1'b1;
        rel  <= 1'b0;
    end
end

wire [8:0] hsw   = {5'd0, r1[6:3]};
wire [8:0] half  = {1'b0, htot[8:1]};
wire       hs_0  = !held && hs_seen && ph < hsw;
wire       vs_0  = !held && vline < 10'd3;
wire       ser_0 = (ph < half && ph + hsw >= half) || ph + hsw >= htot;
wire       cs_0  = vs_0 ? ser_0 : ~hs_0;
wire       hb_0  = held || h >= cpr;
wire       vb_0  = held || !vact;
wire       cv_0  = !hb_0 && !vb_0 && h == r7 && dr == r8;

logic [4:0] d1, d2;
logic       c1, c2;
always_ff @(posedge clk) begin
    if (ce) begin
        d1 <= {hs_0, vs_0, cs_0, hb_0, vb_0};
        d2 <= d1;
        c1 <= cv_0;
        c2 <= c1;
    end
    if (held) begin
        d1 <= 5'b00111;
        d2 <= 5'b00111;
        c1 <= 1'b0;
        c2 <= 1'b0;
    end
end

always_comb begin
    case (r3[7:6])
        2'b00:   {hsyn, vsyn, csyn_n, hbl, vbl} = {hs_0, vs_0, cs_0, hb_0, vb_0};
        2'b10:   {hsyn, vsyn, csyn_n, hbl, vbl} = d1;
        default: {hsyn, vsyn, csyn_n, hbl, vbl} = d2;
    endcase
    case (r3[7:6])
        2'b01:   crv = c1;
        2'b11:   crv = c2;
        default: crv = cv_0;
    endcase
end

assign bl = hbl | vbl;

endmodule
