//============================================================================
//  thief_board.sv - Pacific Novelty CPU and I/O boards (Shark Attack, Thief, NATO Defense)
//  Copyright (C) 2026 Rodimus
//  Based on MAME thief.cpp (Victor Trucco, Mike Balfour, Phil Stroffolino, BSD-3-Clause)
//  flags2: [0] coprocessor board fitted, [1] NATO CPU board rev 3
//============================================================================

module thief_board
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
    output logic        ce_pix,

    input  logic [47:0] in_ports,

    input  logic  [7:0] flags2,

    output chip_pool_pkg::z80r_i_t z80r_0_i,
    input  chip_pool_pkg::z80r_o_t z80r_0_o,
    output chip_pool_pkg::ay8910_i_t ay8910_0_i,
    input  chip_pool_pkg::ay8910_o_t ay8910_0_o,
    output chip_pool_pkg::ay8910_i_t ay8910_1_i,
    input  chip_pool_pkg::ay8910_o_t ay8910_1_o,
    output chip_pool_pkg::i8255_i_t i8255_0_i,
    input  chip_pool_pkg::i8255_o_t i8255_0_o,

    output logic        vtc_ce,
    output logic        vtc_wr,
    output logic        vtc_rd,
    output logic  [3:0] vtc_a,
    output logic  [7:0] vtc_din,
    input  logic  [7:0] vtc_dout,
    input  logic  [7:0] vtc_h,
    input  logic  [5:0] vtc_dr,
    input  logic  [3:0] vtc_r,
    input  logic        vtc_hsyn,
    input  logic        vtc_vsyn,
    input  logic        vtc_hbl,
    input  logic        vtc_vbl,

    output logic [15:0] rom0_a,
    input  logic  [7:0] rom0_d,
    output logic [13:0] rom1_a,
    input  logic  [7:0] rom1_d,
    output logic [13:0] rom2_a,
    input  logic  [7:0] rom2_d,
    output logic [13:0] rom3_a,
    input  logic  [7:0] rom3_d,

    input  logic        crt_flip,
    input  logic  [3:0] h_adj,
    input  logic  [3:0] v_adj,

    output logic  [7:0] video_r,
    output logic  [7:0] video_g,
    output logic  [7:0] video_b,
    output logic        video_hs,
    output logic        video_vs,
    output logic        video_hblank,
    output logic        video_vblank,

    output logic        tape_run,
    output logic        tape_on_l,
    output logic        tape_on_r,

    output logic signed [15:0] audio_l,
    output logic signed [15:0] audio_r,

    input  logic [15:0] hs_address,
    input  logic  [7:0] hs_data_in,
    output logic  [7:0] hs_data_out,
    input  logic        hs_write,

    output ram_pool_pkg::pram_i_t [6:0] pr_i,
    input  ram_pool_pkg::pram_o_t [6:0] pr_o
);

wire two_page = flags2[0];
wire nato     = flags2[1];

logic [3:0] cpu_div;
logic [6:0] ay_div;
logic [6:0] char_cnt;
logic [3:0] dot_div;
logic       ce_cpu, ce_ay, ce_dot, ce_char;

always_ff @(posedge clk) begin
    ce_cpu <= 1'b0;
    ce_ay  <= 1'b0;
    if (!pause) begin
        cpu_div <= cpu_div == (nato ? 4'd9 : 4'd14) ? 4'd0 : cpu_div + 4'd1;
        ce_cpu  <= cpu_div == 4'd0;
        ay_div  <= ay_div == (nato ? 7'd95 : 7'd59) ? 7'd0 : ay_div + 7'd1;
        ce_ay   <= ay_div == 7'd0;
    end
    dot_div  <= dot_div == 4'd11 ? 4'd0 : dot_div + 4'd1;
    char_cnt <= char_cnt == 7'd95 ? 7'd0 : char_cnt + 7'd1;
    ce_dot   <= dot_div == 4'd10;
    ce_char  <= char_cnt == 7'd94;
    if (reset) begin
        cpu_div  <= '0;
        ay_div   <= '0;
        dot_div  <= '0;
        char_cnt <= '0;
    end
end

assign ce_pix = ce_dot;
assign vtc_ce = ce_char;

// 500 ms: longer than the drawn 555 (145 ms), Thief needs 1.4 s between watchdog writes while it draws a maze
localparam logic [24:0] HEARTBEAT = 25'd29999999;
logic [24:0] hb_cnt;
logic  [3:0] beats;
logic        out0;

always_ff @(posedge clk) begin
    if (reset) begin
        hb_cnt <= '0;
        beats  <= 4'd0;
    end
    else if (!pause) begin
        hb_cnt <= hb_cnt == HEARTBEAT ? 25'd0 : hb_cnt + 25'd1;
        if (hb_cnt == HEARTBEAT) beats <= beats == 4'd9 ? 4'd0 : beats + 4'd1;
        if (out0) beats <= 4'd0;
    end
end

wire brd_reset = reset | beats[3];

wire [15:0] a    = z80r_0_o.a;
wire  [7:0] dout = z80r_0_o.dout;
wire mreq  = ~z80r_0_o.mreq_n;
wire iorq  = ~z80r_0_o.iorq_n;
wire m1    = ~z80r_0_o.m1_n;
wire mrd   = mreq & ~z80r_0_o.rd_n;
wire mwr   = mreq & ~z80r_0_o.wr_n;
wire iack  = iorq & m1;
wire io_rd = iorq & ~m1 & ~z80r_0_o.rd_n;
wire io_wr = iorq & ~m1 & ~z80r_0_o.wr_n;

wire rom_cs  = ~a[15] | (nato & a[15:13] == 3'b101);
wire ram_cs  = a[15:13] == 3'b100;
wire vram_cs = a[15:13] == 3'b110 & mreq & z80r_0_o.rfsh_n;
wire cop_cs  = a[15:13] == 3'b111 & two_page;

logic io_rd_q, io_wr_q;
always_ff @(posedge clk) begin
    io_rd_q <= io_rd;
    io_wr_q <= io_wr;
end
wire io_wr_p = io_wr & ~io_wr_q;
wire io_rd_e = ~io_rd & io_rd_q;
assign out0  = io_wr_p & a[7:4] == 4'h0;

logic int_ff, vsyn_q;
always_ff @(posedge clk) begin
    vsyn_q <= vtc_vsyn;
    if (vtc_vsyn & ~vsyn_q & ~pause) int_ff <= 1'b1;
    if (iack | brd_reset)            int_ff <= 1'b0;
end

logic m1_q;
wire  m1_rd = (m1 & mrd & (~nato | rom_cs)) | (nato & io_wr);
always_ff @(posedge clk) begin
    if (brd_reset)   m1_q <= 1'b1;
    else if (ce_cpu) m1_q <= ~m1_rd;
end
wire m1_wait = m1_rd & m1_q;

logic       flip_ff, flip, erase;
logic [1:0] page_ff, page;
logic [3:0] wr_planes;
logic [1:0] rd_plane;
logic [5:0] cmap[16];
logic       cm_pend;
logic [3:0] cm_addr;
logic [5:0] cm_data;
logic [5:0] vtc_last;

always_ff @(posedge clk) begin
    if (io_wr_p) case (a[7:4])
        4'h1: begin
            flip_ff <= dout[0];
            page_ff <= dout[2:1] & {2{two_page}};
            erase   <= dout[6];
        end
        4'h5: begin
            wr_planes <= dout[3:0];
            rd_plane  <= dout[5:4];
        end
        4'h6: if (a[3:0] == 4'h6) vtc_last <= dout[5:0];
        4'h7: begin
            cm_pend <= 1'b1;
            cm_addr <= a[3:0];
            cm_data <= dout[5:0];
        end
        default: ;
    endcase
    if (ce_dot && cm_pend) begin
        for (int e = 0; e < 16; e = e + 1) if (cm_addr == 4'(e)) cmap[e] <= cm_data;
        cm_pend       <= io_wr_p && a[7:4] == 4'h7;
    end
    if (ce_char) begin
        flip <= flip_ff;
        page <= page_ff;
    end
    if (brd_reset) begin
        flip_ff   <= 1'b0;
        page_ff   <= 2'b00;
        erase     <= 1'b0;
        wr_planes <= 4'd0;
        rd_plane  <= 2'd0;
    end
end

assign vtc_wr  = io_wr_p & a[7:4] == 4'h6;
assign vtc_rd  = io_rd_e & a[7:4] == 4'h6;
assign vtc_a   = a[3:0];
assign vtc_din = dout;

wire vid_slot = char_cnt < 7'd48;

logic        wrac, wrack, pac, vdone;
logic [12:0] pa;
logic  [7:0] pd, vrd_latch;
logic  [3:0] pw;
logic [3:0][7:0] vq;
wire         vwr_req = vram_cs & mwr;
wire         pac_end = char_cnt == 7'd95 & pac;

always_ff @(posedge clk) begin
    if (vwr_req && !wrac && !vdone) begin
        wrac <= 1'b1;
        pa   <= a[12:0];
        pd   <= dout;
    end
    if (wrac && !vwr_req) wrack <= 1'b1;
    if (char_cnt == 7'd47) pac <= wrac | vram_cs;
    if (pac_end) begin
        pac <= 1'b0;
        if (wrac) begin
            wrac  <= 1'b0;
            wrack <= 1'b0;
            vdone <= vwr_req && !wrack;
        end
        else begin
            vdone     <= 1'b1;
            vrd_latch <= vq[rd_plane];
        end
    end
    if (!vram_cs) vdone <= 1'b0;
    if (reset) {wrac, wrack, pac, vdone} <= '0;
end

wire vram_wait = vram_cs & ~vdone & (mrd | wrack);

wire  [7:0] y_top  = {vtc_dr, vtc_r[1:0]};
// the picture starts at row last + 1: line y turned 180 degrees is 8 (last + 1) - 1 - y
wire  [7:0] y_crt  = crt_flip ? {vtc_last[4:0], 3'b111} - y_top : y_top;
wire  [4:0] x_crt  = vtc_h[4:0] ^ {5{crt_flip}};
wire [12:0] vid_a  = {y_crt, x_crt} ^ {13{flip}};
wire [13:0] vram_a = vid_slot ? {page[1], vid_a} : {page[0], wrac ? pa : a[12:0]};
wire        cpu_we = pac & wrac & char_cnt == 7'd60;
wire        era_we = erase & char_cnt == 7'd20;

logic [3:0][7:0] vbyte;

logic  [7:0] cop_d, iram_d;
logic  [9:0] prom_a, ctx_a;
logic [12:0] iram_a0, iram_a1;
logic        iram_we, ctx_we;

thief_copro copro
(
    .clk(clk), .reset(brd_reset), .cs(cop_cs), .rd(mrd), .wr(mwr), .a(a[7:0]), .din(dout), .dout(cop_d),
    .prom_a(prom_a), .prom_d(rom1_d), .even_a(rom2_a), .even_d(rom2_d), .odd_a(rom3_a), .odd_d(rom3_d),
    .iram_a0(iram_a0), .iram_a1(iram_a1), .iram_d(iram_d), .iram_we(iram_we), .iram_q0(pr_o[5].a_q), .iram_q1(pr_o[5].b_q),
    .ctx_a(ctx_a), .ctx_we(ctx_we), .ctx_q(pr_o[6].a_q)
);
assign rom1_a = {4'd0, prom_a};

logic [3:0][7:0] shift;

assign pw = (cpu_we | era_we) ? wr_planes : 4'd0;

always_comb begin
    pr_i = '0;
    pr_i[0].a_addr = {4'd0, a[11:0]};
    pr_i[0].a_d    = dout;
    pr_i[0].a_we   = ram_cs & mwr;
    pr_i[0].b_addr = {4'd0, hs_address[11:0]};
    pr_i[0].b_d    = hs_data_in;
    pr_i[0].b_we   = hs_write;
    for (int i = 0; i < 4; i = i + 1) begin
        pr_i[i+1].a_addr = {2'b00, vram_a};
        pr_i[i+1].a_d    = vid_slot ? 8'd0 : pd;
        pr_i[i+1].a_we   = pw[i];
        vq[i]            = pr_o[i+1].a_q;
    end
    pr_i[5].a_addr = {3'd0, iram_a0};
    pr_i[5].a_d    = iram_d;
    pr_i[5].a_we   = iram_we;
    pr_i[5].b_addr = {3'd0, iram_a1};
    pr_i[6].a_addr = {6'd0, ctx_a};
    pr_i[6].a_d    = dout;
    pr_i[6].a_we   = ctx_we;
end

assign hs_data_out = pr_o[0].b_q;

wire rev = flip ^ crt_flip;

always_ff @(posedge clk) begin
    if (char_cnt == 7'd16) vbyte <= erase ? '0 : vq;
    if (ce_dot) begin
        for (int i = 0; i < 4; i = i + 1)
            shift[i] <= ce_char ? vbyte[i] : rev ? {1'b0, shift[i][7:1]} : {shift[i][6:0], 1'b0};
    end
end

wire [3:0] pix  = rev ? {shift[3][0], shift[2][0], shift[1][0], shift[0][0]} : {shift[3][7], shift[2][7], shift[1][7], shift[0][7]};
wire [5:0] rgb6 = cmap[cm_pend ? cm_addr : pix];

function automatic logic [7:0] gun(input logic [1:0] d);
    case (d)
        2'd0: gun = 8'h00;
        2'd1: gun = 8'h80;
        2'd2: gun = 8'hBF;
        2'd3: gun = 8'hFF;
    endcase
endfunction

always_ff @(posedge clk) if (ce_dot) begin
    video_hblank <= vtc_hbl;
    video_vblank <= vtc_vbl;
    video_r      <= (vtc_hbl | vtc_vbl) ? 8'd0 : gun(rgb6[1:0]);
    video_g      <= (vtc_hbl | vtc_vbl) ? 8'd0 : gun(rgb6[3:2]);
    video_b      <= (vtc_hbl | vtc_vbl) ? 8'd0 : gun(rgb6[5:4]);
end

logic [11:0] hp, h_len, h_wid;
logic  [9:0] vp, v_len;
logic        hs_q, vs_q;
wire signed [12:0] hp_s = $signed({1'b0, hp}) - 13'($signed(h_adj));
wire signed [10:0] vp_s = $signed({1'b0, vp}) - 11'($signed(v_adj));
wire [11:0] hp_w = hp_s < 0 ? 12'(hp_s + $signed({1'b0, h_len})) : 12'(hp_s >= $signed({1'b0, h_len}) ? hp_s - $signed({1'b0, h_len}) : hp_s);
wire  [9:0] vp_w = vp_s < 0 ? 10'(vp_s + $signed({1'b0, v_len})) : 10'(vp_s >= $signed({1'b0, v_len}) ? vp_s - $signed({1'b0, v_len}) : vp_s);

always_ff @(posedge clk) if (ce_dot) begin
    hs_q <= vtc_hsyn;
    hp   <= hp + 12'd1;
    if (!vtc_hsyn && hs_q) h_wid <= hp + 12'd1;
    if (vtc_hsyn && !hs_q) begin
        hp    <= 12'd0;
        h_len <= hp + 12'd1;
        vs_q  <= vtc_vsyn;
        vp    <= vp + 10'd1;
        if (vtc_vsyn && !vs_q) begin
            vp    <= 10'd0;
            v_len <= vp + 10'd1;
        end
    end
    video_hs <= hp_w < h_wid;
    if (hp_w == 12'd0) video_vs <= vp_w < 10'd3;
end

wire ppi_cs = a[7:4] == 4'h3;
wire ay_cs  = a[7:4] == 4'h4;
wire ay_wr  = io_wr & ay_cs;
wire ay_rd  = io_rd & ay_cs & a[0];

wire [7:0] sel = i8255_0_o.pa_out;
wire [7:0] pb  = (sel[0] ? in_ports[7:0]   : 8'hFF) & (sel[1] ? in_ports[15:8]  : 8'hFF)
               & (sel[2] ? in_ports[23:16] : 8'hFF) & (sel[3] ? in_ports[31:24] : 8'hFF);

always_comb begin
    i8255_0_i         = '0;
    i8255_0_i.reset   = brd_reset;
    i8255_0_i.cs      = iorq & ~m1 & ppi_cs;
    i8255_0_i.rd      = io_rd & ppi_cs;
    i8255_0_i.wr      = io_wr_p & ppi_cs;
    i8255_0_i.a       = a[1:0];
    i8255_0_i.din     = dout;
    i8255_0_i.pa_in   = 8'hFF;
    i8255_0_i.pb_in   = pb;
    i8255_0_i.pc_in   = 8'hFF;
    i8255_0_i.stb_a_n = 1'b1;
    i8255_0_i.ack_a_n = 1'b1;
    i8255_0_i.pc2_n   = 1'b1;

    ay8910_0_i        = '0;
    ay8910_0_i.rst    = brd_reset;
    ay8910_0_i.ce     = ce_ay;
    ay8910_0_i.sel    = 1'b1;
    ay8910_0_i.bc2    = 1'b1;
    ay8910_0_i.din    = dout;
    ay8910_0_i.ioa_in = 8'hFF;
    ay8910_0_i.iob_in = 8'hFF;
    ay8910_1_i        = ay8910_0_i;
    ay8910_0_i.bdir   = ay_wr & ~a[1];
    ay8910_0_i.bc1    = ~a[1] & ((ay_wr & ~a[0]) | ay_rd);
    ay8910_1_i.bdir   = ay_wr & a[1];
    ay8910_1_i.bc1    = a[1] & ((ay_wr & ~a[0]) | ay_rd);
end

assign tape_run  = ~brd_reset & ~i8255_0_o.pc_out[5];
assign tape_on_l = ~i8255_0_o.pc_out[4];
assign tape_on_r = ~i8255_0_o.pc_out[6];

assign rom0_a = a;

logic [7:0] di;
always_comb begin
    di = 8'hFF;
    if (io_rd) case (a[7:4])
        4'h3:    di = i8255_0_o.dout;
        4'h4:    di = a[1] ? ay8910_1_o.dout : ay8910_0_o.dout;
        4'h6:    di = vtc_dout;
        default: di = 8'hFF;
    endcase
    else if (mrd) begin
        if (rom_cs)       di = rom0_d;
        else if (ram_cs)  di = pr_o[0].a_q;
        else if (vram_cs) di = vrd_latch;
        else if (cop_cs)  di = cop_d;
    end
end

always_comb begin
    z80r_0_i         = '0;
    z80r_0_i.reset_n = ~brd_reset;
    z80r_0_i.ce      = ce_cpu;
    z80r_0_i.wait_n  = ~(m1_wait | vram_wait);
    z80r_0_i.int_n   = ~int_ff;
    z80r_0_i.nmi_n   = in_ports[28];
    z80r_0_i.busrq_n = 1'b1;
    z80r_0_i.di      = di;
end

logic signed [25:0] c3a_f, c3c_f, d3_f, c3_f;
function automatic logic signed [15:0] lvl(input logic [15:0] v);
    lvl = $signed(v + 16'd4096);
endfunction
wire  signed [15:0] d3_a = lvl(ay8910_0_o.ch_val[15:0]);
wire  signed [15:0] d3_b = lvl(ay8910_0_o.ch_val[31:16]);
wire  signed [15:0] d3_c = lvl(ay8910_0_o.ch_val[47:32]);
wire  signed [15:0] c3_a = lvl(ay8910_1_o.ch_val[15:0]);
wire  signed [15:0] c3_b = lvl(ay8910_1_o.ch_val[31:16]);
wire  signed [15:0] c3_c = lvl(ay8910_1_o.ch_val[47:32]);
wire  signed [17:0] d3_mix = 18'(d3_a) + 18'(d3_b) + 18'(d3_c);
wire  signed [17:0] c3_mix = 18'($signed(c3a_f[25:9])) + 18'(c3_b) + 18'($signed(c3c_f[25:9]));

logic [5:0] us_div;
logic       ce_1m;
always_ff @(posedge clk) begin
    us_div <= us_div == 6'd59 ? 6'd0 : us_div + 6'd1;
    ce_1m  <= us_div == 6'd0;
    if (ce_1m) begin
        c3a_f <= c3a_f + 26'(c3_a) - 26'($signed(c3a_f[25:9]));
        c3c_f <= c3c_f + 26'(c3_c) - 26'($signed(c3c_f[25:9]));
        d3_f  <= d3_f + 26'(d3_mix) - 26'($signed(d3_f[25:8]));
        c3_f  <= c3_f + 26'(c3_mix) - 26'($signed(c3_f[25:8]));
    end
    if (reset) begin
        us_div <= '0;
        c3a_f  <= '0;
        c3c_f  <= '0;
        d3_f   <= '0;
        c3_f   <= '0;
    end
end

wire signed [17:0] psg_a = two_page ? d3_mix : $signed(d3_f[25:8]);
wire signed [17:0] psg_b = two_page ? c3_mix : $signed(c3_f[25:8]);
logic signed [17:0] a_ac, b_ac;
dc_block #(.DW(18), .K(15)) dc_a (.clk(clk), .cen(ce_1m), .rst(reset), .din(psg_a), .dout(a_ac));
dc_block #(.DW(18), .K(15)) dc_b (.clk(clk), .cen(ce_1m), .rst(reset), .din(psg_b), .dout(b_ac));

function automatic logic signed [15:0] sat(input logic signed [18:0] v);
    sat = v > 19'sd32767 ? 16'sh7FFF : v < -19'sd32768 ? 16'sh8000 : v[15:0];
endfunction

always_ff @(posedge clk) begin
    audio_l <= sat((19'(a_ac) >>> 1) + (19'(b_ac) >>> 2));
    audio_r <= sat((19'(b_ac) >>> 1) + (19'(a_ac) >>> 2));
end

endmodule
