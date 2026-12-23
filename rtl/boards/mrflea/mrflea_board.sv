//============================================================================
//  mrflea_board.sv - The Amazing Adventures of Mr. F. Lea (Pacific Novelty)
//  Copyright (C) 2026 Rodimus
//  Based on MAME mrflea.cpp (Phil Stroffolino, BSD-3-Clause)
//============================================================================

module mrflea_board
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
    output logic        ce_pix,

    input  logic [47:0] in_ports,

    output chip_pool_pkg::z80r_i_t z80r_0_i,
    input  chip_pool_pkg::z80r_o_t z80r_0_o,
    output chip_pool_pkg::z80r_i_t z80r_1_i,
    input  chip_pool_pkg::z80r_o_t z80r_1_o,
    output chip_pool_pkg::ay8910_i_t ay8910_0_i,
    input  chip_pool_pkg::ay8910_o_t ay8910_0_o,
    output chip_pool_pkg::ay8910_i_t ay8910_1_i,
    input  chip_pool_pkg::ay8910_o_t ay8910_1_o,
    output chip_pool_pkg::ay8910_i_t ay8910_2_i,
    input  chip_pool_pkg::ay8910_o_t ay8910_2_o,
    output chip_pool_pkg::ay8910_i_t ay8910_3_i,
    input  chip_pool_pkg::ay8910_o_t ay8910_3_o,
    output chip_pool_pkg::i8255_i_t i8255_0_i,
    input  chip_pool_pkg::i8255_o_t i8255_0_o,
    output chip_pool_pkg::i8255_i_t i8255_1_i,
    input  chip_pool_pkg::i8255_o_t i8255_1_o,
    output chip_pool_pkg::pic8259_i_t pic8259_0_i,
    input  chip_pool_pkg::pic8259_o_t pic8259_0_o,

    output logic [15:0] rom0_a,
    input  logic  [7:0] rom0_d,
    output logic [13:0] rom1_a,
    input  logic  [7:0] rom1_d,
    output logic [13:0] spr_a,
    input  logic  [7:0] rom2_d,
    input  logic  [7:0] rom3_d,
    input  logic  [7:0] rom4_d,
    input  logic  [7:0] rom5_d,
    output logic [15:0] rom6_a,
    input  logic  [7:0] rom6_d,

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

    output logic signed [15:0] audio,

    input  logic [15:0] hs_address,
    input  logic  [7:0] hs_data_in,
    output logic  [7:0] hs_data_out,
    input  logic        hs_write,

    output ram_pool_pkg::pram_i_t [6:0] pr_i,
    input  ram_pool_pkg::pram_o_t [6:0] pr_o
);

logic [3:0] div_m, div_s;
logic [4:0] div_a;
logic [3:0] dot;
logic       ce_m, ce_s, ce_ay;
logic [8:0] hc, vc;

always_ff @(posedge clk) begin
    ce_m  <= 1'b0;
    ce_s  <= 1'b0;
    ce_ay <= 1'b0;
    if (!pause) begin
        div_m <= div_m == 4'd14 ? 4'd0 : div_m + 4'd1;
        div_s <= div_s == 4'd9  ? 4'd0 : div_s + 4'd1;
        div_a <= div_a == 5'd29 ? 5'd0 : div_a + 5'd1;
        ce_m  <= div_m == 4'd0;
        ce_s  <= div_s == 4'd0;
        ce_ay <= div_a == 5'd0;
    end
    dot    <= dot == 4'd11 ? 4'd0 : dot + 4'd1;
    ce_pix <= dot == 4'd10;
    if (ce_pix) begin
        hc <= hc == 9'd319 ? 9'd0 : hc + 9'd1;
        if (hc == 9'd319) vc <= vc == 9'd261 ? 9'd0 : vc + 9'd1;
    end
    if (reset) begin
        div_m <= '0;
        div_s <= '0;
        div_a <= '0;
        dot   <= '0;
        hc    <= '0;
        vc    <= '0;
    end
end

wire vblank = vc >= 9'd248;

wire [15:0] ma    = z80r_0_o.a;
wire  [7:0] mdo   = z80r_0_o.dout;
wire        m_rd  = ~z80r_0_o.mreq_n & ~z80r_0_o.rd_n;
wire        m_wr  = ~z80r_0_o.mreq_n & ~z80r_0_o.wr_n;
wire        m_io  = ~z80r_0_o.iorq_n & z80r_0_o.m1_n;
wire        m_iow = m_io & ~z80r_0_o.wr_n;
wire        m_ior = m_io & ~z80r_0_o.rd_n;
wire        m_ack = ~z80r_0_o.iorq_n & ~z80r_0_o.m1_n;

wire wram_cs = ma[15:12] == 4'hC;
wire vram_cs = ma[15:11] == 5'b11100;
wire pal_cs  = ma[15:10] == 6'b111010;
wire sram_cs = ma[15:10] == 6'b111011;

logic m_iow_q, vbl_q, m_int;
logic [1:0] bank;
always_ff @(posedge clk) begin
    m_iow_q <= m_iow;
    vbl_q   <= vblank;
    if (vblank & ~vbl_q & ~pause) m_int <= 1'b1;
    if (m_ack) m_int <= 1'b0;
    if (m_iow && ma[7:0] == 8'h60) bank <= {mdo[2], mdo[4]};
    if (reset) begin
        m_int <= 1'b0;
        bank  <= 2'b00;
    end
end
wire m_iow_p = m_iow & ~m_iow_q;

logic [11:0] pal[32];
always_ff @(posedge clk) begin
    for (int e = 0; e < 32; e = e + 1) if (m_wr && pal_cs && ma[5:1] == 5'(e)) begin
        if (ma[0]) pal[e][11:8] <= mdo[3:0];
        else       pal[e][7:0]  <= mdo;
    end
end

wire [15:0] sa    = z80r_1_o.a;
wire  [7:0] sdo   = z80r_1_o.dout;
wire        s_rd  = ~z80r_1_o.mreq_n & ~z80r_1_o.rd_n;
wire        s_wr  = ~z80r_1_o.mreq_n & ~z80r_1_o.wr_n;
wire        s_io  = ~z80r_1_o.iorq_n & z80r_1_o.m1_n;
wire        s_iow = s_io & ~z80r_1_o.wr_n;
wire        s_ior = s_io & ~z80r_1_o.rd_n;

wire sram1_cs = sa[15:13] == 3'b100;
wire pic_cs   = sa[7:4] == 4'h1;
wire sppi_cs  = sa[7:4] == 4'h2;
wire ay_cs    = sa[7:4] == 4'h4;

logic s_iow_q, s_ior_q, pic_rq;
always_ff @(posedge clk) begin
    s_iow_q <= s_iow;
    s_ior_q <= s_ior;
    pic_rq  <= s_ior & pic_cs;
end
wire s_iow_p = s_iow & ~s_iow_q;

assign rom0_a = ma;
assign rom1_a = sa[13:0];

logic [7:0] ay_d;
always_comb begin
    case (sa[2:1])
        2'd0: ay_d = ay8910_0_o.dout;
        2'd1: ay_d = ay8910_1_o.dout;
        2'd2: ay_d = ay8910_2_o.dout;
        2'd3: ay_d = ay8910_3_o.dout;
    endcase
end

always_comb begin
    z80r_0_i         = '0;
    z80r_0_i.reset_n = ~reset;
    z80r_0_i.ce      = ce_m;
    z80r_0_i.wait_n  = 1'b1;
    z80r_0_i.int_n   = ~m_int;
    z80r_0_i.nmi_n   = 1'b1;
    z80r_0_i.busrq_n = 1'b1;
    z80r_0_i.di      = 8'hFF;
    if (m_ior && ma[7:2] == 6'b010000)       z80r_0_i.di = i8255_0_o.dout;
    else if (m_rd) begin
        if (ma[15:14] != 2'b11)              z80r_0_i.di = rom0_d;
        else if (wram_cs)                    z80r_0_i.di = pr_o[0].a_q;
        else if (vram_cs)                    z80r_0_i.di = ma[10] ? pr_o[2].a_q : pr_o[1].a_q;
        else if (pal_cs)                     z80r_0_i.di = ma[0] ? {4'd0, pal[ma[5:1]][11:8]} : pal[ma[5:1]][7:0];
        else if (sram_cs)                    z80r_0_i.di = (ma[1:0] == 2'd3) ? pr_o[4].a_q : pr_o[3].a_q;
    end

    z80r_1_i         = '0;
    z80r_1_i.reset_n = ~reset;
    z80r_1_i.ce      = ce_s;
    z80r_1_i.wait_n  = 1'b1;
    z80r_1_i.int_n   = ~pic8259_0_o.int_o;
    z80r_1_i.nmi_n   = 1'b1;
    z80r_1_i.busrq_n = 1'b1;
    z80r_1_i.di      = 8'hFF;
    if (s_ior) begin
        if (pic_cs)                          z80r_1_i.di = pic8259_0_o.dout;
        else if (sppi_cs)                    z80r_1_i.di = i8255_1_o.dout;
        else if (ay_cs && !sa[0])            z80r_1_i.di = ay_d;
    end
    else if (s_rd) begin
        if (sa[15:14] == 2'b00)              z80r_1_i.di = rom1_d;
        else if (sram1_cs)                   z80r_1_i.di = pr_o[6].a_q;
    end
end

always_comb begin
    i8255_0_i         = '0;
    i8255_0_i.reset   = reset;
    i8255_0_i.cs      = m_io & ma[7:2] == 6'b010000;
    i8255_0_i.rd      = m_ior & ma[7:2] == 6'b010000;
    i8255_0_i.wr      = m_iow_p & ma[7:2] == 6'b010000;
    i8255_0_i.a       = ma[1:0];
    i8255_0_i.din     = mdo;
    i8255_0_i.pa_in   = 8'hFF;
    i8255_0_i.pb_in   = i8255_1_o.pb_out;
    i8255_0_i.pc_in   = 8'hFF;
    i8255_0_i.stb_a_n = 1'b1;
    i8255_0_i.ack_a_n = i8255_1_o.pc_out[5];
    i8255_0_i.pc2_n   = i8255_1_o.pc_out[1];

    i8255_1_i         = '0;
    i8255_1_i.reset   = reset;
    i8255_1_i.cs      = s_io & sppi_cs;
    i8255_1_i.rd      = s_ior & sppi_cs;
    i8255_1_i.wr      = s_iow_p & sppi_cs;
    i8255_1_i.a       = sa[1:0];
    i8255_1_i.din     = sdo;
    i8255_1_i.pa_in   = i8255_0_o.pa_out;
    i8255_1_i.pb_in   = 8'hFF;
    i8255_1_i.pc_in   = 8'hFF;
    i8255_1_i.stb_a_n = i8255_0_o.pc_out[7];
    i8255_1_i.ack_a_n = 1'b1;
    i8255_1_i.pc2_n   = i8255_0_o.pc_out[1];

    pic8259_0_i       = '0;
    pic8259_0_i.rst   = reset;
    pic8259_0_i.sp    = 1'b1;
    pic8259_0_i.ir    = {6'd0, vblank, i8255_1_o.pc_out[3]};
    pic8259_0_i.wr    = s_iow_p & pic_cs;
    pic8259_0_i.rd    = pic_rq & ~(s_ior & pic_cs);
    pic8259_0_i.a0    = sa[0];
    pic8259_0_i.din   = sdo;
end

wire ay_w = s_iow & ay_cs;
wire ay_r = s_ior & ay_cs & ~sa[0];

always_comb begin
    ay8910_0_i        = '0;
    ay8910_0_i.rst    = reset;
    ay8910_0_i.ce     = ce_ay;
    ay8910_0_i.sel    = 1'b1;
    ay8910_0_i.bc2    = 1'b1;
    ay8910_0_i.din    = sdo;
    ay8910_0_i.ioa_in = 8'hFF;
    ay8910_0_i.iob_in = 8'hFF;
    ay8910_1_i        = ay8910_0_i;
    ay8910_2_i        = ay8910_0_i;
    ay8910_3_i        = ay8910_0_i;
    ay8910_0_i.ioa_in = in_ports[31:24];
    ay8910_0_i.iob_in = in_ports[23:16];
    ay8910_2_i.ioa_in = in_ports[15:8];
    ay8910_2_i.iob_in = in_ports[7:0];
    ay8910_3_i.ioa_in = in_ports[39:32];
    ay8910_0_i.bdir   = ay_w & sa[2:1] == 2'd0;
    ay8910_1_i.bdir   = ay_w & sa[2:1] == 2'd1;
    ay8910_2_i.bdir   = ay_w & sa[2:1] == 2'd2;
    ay8910_3_i.bdir   = ay_w & sa[2:1] == 2'd3;
    ay8910_0_i.bc1    = ((ay_w & sa[0]) | ay_r) & sa[2:1] == 2'd0;
    ay8910_1_i.bc1    = ((ay_w & sa[0]) | ay_r) & sa[2:1] == 2'd1;
    ay8910_2_i.bc1    = ((ay_w & sa[0]) | ay_r) & sa[2:1] == 2'd2;
    ay8910_3_i.bc1    = ((ay_w & sa[0]) | ay_r) & sa[2:1] == 2'd3;
end

wire signed [19:0] mix0 = 20'($signed(ay8910_0_o.mix));
wire signed [19:0] mix1 = 20'($signed(ay8910_1_o.mix));
wire signed [19:0] mix2 = 20'($signed(ay8910_2_o.mix));
wire signed [19:0] mix3 = 20'($signed(ay8910_3_o.mix));
logic signed [19:0] mix;
wire  signed [19:0] mix_ac;
logic [5:0] us_div;
always_ff @(posedge clk) begin
    us_div <= us_div == 6'd59 ? 6'd0 : us_div + 6'd1;
    mix    <= mix0 + mix1 + mix2 + mix3 + 20'sd49152;
    if (reset) begin
        us_div <= '0;
        mix    <= '0;
    end
end
dc_block #(.DW(20), .K(15)) dc (.clk(clk), .cen(us_div == 6'd0), .rst(reset), .din(mix), .dout(mix_ac));
wire signed [17:0] mix_q = mix_ac[19:2];
always_ff @(posedge clk) audio <= mix_q > 18'sd32767 ? 16'sh7FFF : mix_q < -18'sd32768 ? 16'sh8000 : mix_q[15:0];

wire [8:0] v_nx  = vc == 9'd261 ? 9'd0 : vc + 9'd1;
wire [7:0] line  = crt_flip ? 8'd247 - v_nx[7:0] : v_nx[7:0];

typedef enum logic [2:0] { S_IDLE, S_Y, S_YW, S_X, S_T, S_ROM, S_WAIT, S_PIX } sst_t;
sst_t        sst;
logic  [5:0] sn;
logic  [1:0] sb;
logic  [3:0] srow, spx;
logic  [8:0] sx;
logic  [8:0] stile;
logic        half;
logic [31:0] sbits;
wire   [7:0] sq   = pr_o[3].b_q;
wire   [7:0] dy   = line - sq + 8'd13;
wire   [8:0] lbx  = sx + {5'd0, spx};
wire   [3:0] spen = {sbits[31], sbits[23], sbits[15], sbits[7]};
wire         lb_we = sst == S_PIX && spen != 4'd0 && lbx >= 9'd16 && lbx < 9'd232;
logic        sst_d;

assign spr_a = {stile, srow, half};

always_ff @(posedge clk) begin
    sst_d <= 1'b0;
    case (sst)
        S_IDLE: if (hc == 9'd0 && ce_pix && v_nx < 9'd248) begin
            sn  <= 6'd0;
            sb  <= 2'd0;
            sst <= S_Y;
        end
        S_Y:  sst <= S_YW;
        S_YW: if (dy < 8'd16) begin
            srow <= dy[3:0];
            sb   <= 2'd1;
            sst  <= S_X;
        end
        else begin
            sn  <= sn + 6'd1;
            sst <= sn == 6'd63 ? S_IDLE : S_Y;
        end
        S_X: begin
            sst_d <= 1'b1;
            if (sst_d) begin
                sst_d <= 1'b0;
                sx    <= {1'b0, sq} - 9'd3;
                sb    <= 2'd2;
                sst   <= S_T;
            end
        end
        S_T: begin
            sst_d <= 1'b1;
            if (sst_d) begin
                sst_d <= 1'b0;
                stile <= {pr_o[4].b_q[0], sq};
                half  <= 1'b0;
                spx   <= 4'd0;
                sst   <= S_ROM;
            end
        end
        S_ROM:  sst <= S_WAIT;
        S_WAIT: begin
            sbits <= {rom2_d, rom3_d, rom4_d, rom5_d};
            sst   <= S_PIX;
        end
        S_PIX: begin
            spx   <= spx + 4'd1;
            sbits <= {sbits[30:24], 1'b0, sbits[22:16], 1'b0, sbits[14:8], 1'b0, sbits[6:0], 1'b0};
            if (spx[2:0] == 3'd7) begin
                half <= 1'b1;
                sst  <= S_ROM;
                if (half) begin
                    sn  <= sn + 6'd1;
                    sb  <= 2'd0;
                    sst <= sn == 6'd63 ? S_IDLE : S_Y;
                end
            end
        end
    endcase
    if (reset) sst <= S_IDLE;
end

wire [7:0] px = crt_flip ? 8'd255 - hc[7:0] : hc[7:0];
wire [7:0] py = crt_flip ? 8'd247 - vc[7:0] : vc[7:0];

logic [3:0] bg_pen, sp_pen;
assign rom6_a = {bank, pr_o[2].b_q[0], pr_o[1].b_q, py[2:0], px[2:1]};

wire [4:0]  pen = sp_pen != 4'd0 ? {1'b1, sp_pen} : {1'b0, bg_pen};
wire [11:0] rgb = pal[pen];

wire [8:0] hs_at = 9'd280 + {{5{h_adj[3]}}, h_adj};
wire [8:0] vs_at = 9'd253 + {{5{v_adj[3]}}, v_adj};
wire       show  = hc < 9'd256 && !vblank;

always_ff @(posedge clk) begin
    if (dot == 4'd6) begin
        bg_pen <= px[0] ? rom6_d[3:0] : rom6_d[7:4];
        sp_pen <= pr_o[5].b_q[3:0];
    end
    if (ce_pix) begin
        video_hblank <= hc >= 9'd256;
        video_vblank <= vblank;
        {video_r, video_g, video_b} <= show ? {{2{rgb[11:8]}}, {2{rgb[7:4]}}, {2{rgb[3:0]}}} : 24'd0;
        video_hs <= hc >= hs_at && hc < hs_at + 9'd24;
        if (hc == hs_at) video_vs <= vc >= vs_at && vc < vs_at + 9'd3;
    end
end

always_comb begin
    pr_i = '0;
    pr_i[0].a_addr = {4'd0, ma[11:0]};
    pr_i[0].a_d    = mdo;
    pr_i[0].a_we   = m_wr & wram_cs;
    pr_i[0].b_addr = {4'd0, hs_address[11:0]};
    pr_i[0].b_d    = hs_data_in;
    pr_i[0].b_we   = hs_write;
    pr_i[1].a_addr = {6'd0, ma[9:0]};
    pr_i[1].a_d    = mdo;
    pr_i[1].a_we   = m_wr & vram_cs;
    pr_i[1].b_addr = {6'd0, py[7:3], px[7:3]};
    pr_i[2].a_addr = {6'd0, ma[9:0]};
    pr_i[2].a_d    = {7'd0, ma[10]};
    pr_i[2].a_we   = m_wr & vram_cs;
    pr_i[2].b_addr = {6'd0, py[7:3], px[7:3]};
    pr_i[3].a_addr = {8'd0, ma[7:1], ma[0] & ~(m_wr & ma[1])};
    pr_i[3].a_d    = mdo;
    pr_i[3].a_we   = m_wr & sram_cs;
    pr_i[3].b_addr = {8'd0, sn, sb};
    pr_i[4].a_addr = {10'd0, ma[7:2]};
    pr_i[4].a_d    = {7'd0, ma[0]};
    pr_i[4].a_we   = m_wr & sram_cs & ma[1];
    pr_i[4].b_addr = {10'd0, sn};
    pr_i[5].a_addr = {7'd0, ~vc[0], lbx[7:0]};
    pr_i[5].a_d    = {4'd0, spen};
    pr_i[5].a_we   = lb_we;
    pr_i[5].b_addr = {7'd0, vc[0], px};
    pr_i[5].b_we   = dot == 4'd8 && show;
    pr_i[6].a_addr = {7'd0, sa[12], sa[7:0]};
    pr_i[6].a_d    = sdo;
    pr_i[6].a_we   = s_wr & sram1_cs;
end

assign hs_data_out = pr_o[0].b_q;

endmodule
