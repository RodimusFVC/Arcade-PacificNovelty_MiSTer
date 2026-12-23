//============================================================================
//  thief_copro.sv - Pacific Novelty coprocessor board (Thief, NATO Defense)
//  Copyright (C) 2026 Rodimus
//============================================================================

module thief_copro
(
    input  logic        clk,
    input  logic        reset,

    input  logic        cs,
    input  logic        rd,
    input  logic        wr,
    input  logic  [7:0] a,
    input  logic  [7:0] din,
    output logic  [7:0] dout,

    output logic  [9:0] prom_a,
    input  logic  [7:0] prom_d,

    output logic [13:0] even_a,
    input  logic  [7:0] even_d,
    output logic [13:0] odd_a,
    input  logic  [7:0] odd_d,

    output logic [12:0] iram_a0,
    output logic [12:0] iram_a1,
    output logic  [7:0] iram_d,
    output logic        iram_we,
    input  logic  [7:0] iram_q0,
    input  logic  [7:0] iram_q1,

    output logic  [9:0] ctx_a,
    output logic        ctx_we,
    input  logic  [7:0] ctx_q
);

// PROM C8 is a Z80 copy loop with blank operands that this board fills in; TC on its A7 turns the closing JP (HL) into RET
logic       tc;
logic [1:0] ph;
logic [7:0] ctl, code;

assign prom_a = ph[1] ? {2'b10, tc, a[6:0]} : {2'b00, 1'b0, a[6:0]};

always_ff @(posedge clk) begin
    ph <= ph + 2'd1;
    if (ph == 2'd1) ctl  <= prom_d;
    if (ph == 2'd3) code <= prom_d;
end

wire       sel  = cs & (rd | wr);
wire       fsel = ~a[7];

logic       sel_q, wr_q, fsel_q;
logic [7:0] ctl_q, din_q, a_q;

always_ff @(posedge clk) begin
    sel_q <= sel & ~reset;
    if (sel) begin
        wr_q   <= wr;
        fsel_q <= fsel;
        ctl_q  <= ctl;
        din_q  <= din;
        a_q    <= a;
    end
end

wire       fin  = sel_q & ~sel;
wire       fwr  = wr_q & fsel_q;
wire [2:0] wfn  = ctl_q[5:3];
wire       xy   = fsel_q & ctl_q[6];
wire       img  = fsel_q & ctl_q[7] & ~ctl_q[6];

logic [7:0] status;
wire        flip = status[0], ia_up = status[1], lc_up = status[2], xa_up = status[3], ya_up = status[4];

logic [7:0] xcnt, ycnt, xcnt_l, ya, xa_l;
logic [4:0] xa;
logic [15:0] ia;

wire  xtc = xcnt == {8{lc_up}};
wire  rel = xtc & xy;
wire  ial_tc = ia[7:0] == {8{ia_up}};
assign tc = xtc & (ycnt == {8{lc_up}});

function automatic logic [7:0] step(input logic [7:0] v, input logic up);
    step = up ? v + 8'd1 : v - 8'd1;
endfunction

always_ff @(posedge clk) begin
    if (fin) begin
        if (fwr && wfn == 3'd4) begin
            xcnt   <= din_q;
            xcnt_l <= din_q;
        end
        else if (rel) xcnt <= xcnt_l;
        else if (xy)  xcnt <= step(xcnt, lc_up);

        if (fwr && wfn == 3'd5) ycnt <= din_q;
        else if (rel)           ycnt <= step(ycnt, lc_up);

        if (fwr && wfn == 3'd2) begin
            xa   <= din_q[7:3];
            xa_l <= din_q;
        end
        else if (rel) xa <= xa_l[7:3];
        else if (xy)  xa <= xa_up ? xa + 5'd1 : xa - 5'd1;

        if (fwr && wfn == 3'd3) ya <= din_q;
        else if (rel)           ya <= step(ya, ya_up);

        if (fwr && wfn == 3'd0) ia[7:0] <= din_q;
        else if (img)           ia[7:0] <= step(ia[7:0], ia_up);

        if (fwr && wfn == 3'd1)   ia[15:8] <= din_q;
        else if (img && ial_tc)   ia[15:8] <= step(ia[15:8], ia_up);

        if (fwr && wfn == 3'd7) status <= din_q;
    end
    if (reset) begin
        status <= '0;
        {xcnt, ycnt, xcnt_l, ya, xa_l, xa, ia} <= '0;
    end
end

wire [15:0] ia1   = ia + 16'd1;
wire [15:0] evn   = ia[0] ? ia1 : ia;
wire [15:0] odd   = ia[0] ? ia : ia1;

assign even_a = {evn[14:13] - 2'd1, evn[12:1]};
assign odd_a  = {odd[14:13] - 2'd1, odd[12:1]};

assign iram_a0 = ia[12:0];
assign iram_a1 = ia1[12:0];
assign iram_d  = din_q;
assign iram_we = fin & fwr & wfn == 3'd6 & ia[15:13] == 3'd0;

wire [7:0] m0 = ia[15:13] == 3'd0 ? iram_q0 : ia[15] ? 8'hFF : ia[0] ? odd_d : even_d;
wire [7:0] m1 = ia1[15:13] == 3'd0 ? iram_q1 : ia1[15] ? 8'hFF : ia[0] ? even_d : odd_d;

wire [15:0] pair = {m0, m1} >> xa_l[2:0];
wire  [7:0] bar  = flip ? {pair[0], pair[1], pair[2], pair[3], pair[4], pair[5], pair[6], pair[7]} : pair[7:0];

logic [3:0] seg;
always_ff @(posedge clk) begin
    if (fin && wr_q && a_q[7:6] == 2'b11) seg <= din_q[3:0];
    if (reset) seg <= '0;
end
assign ctx_a  = {seg, a[5:0]};
assign ctx_we = cs & wr & a[7:6] == 2'b10;

always_comb begin
    dout = 8'hFF;
    if (a[7]) begin
        if (!a[6]) dout = ctx_q;
    end
    else case (ctl[2:0])
        3'd1: dout = code;
        3'd2: dout = {ya[2:0], xa};
        3'd3: dout = {status[7:5], ya[7:3]};
        3'd4: dout = xcnt;
        3'd5: dout = ycnt;
        3'd6: dout = m0;
        3'd7: dout = bar;
        default: dout = 8'hFF;
    endcase
end

endmodule
