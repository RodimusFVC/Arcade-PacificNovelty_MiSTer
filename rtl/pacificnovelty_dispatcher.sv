//============================================================================
//  pacificnovelty_dispatcher - PacificNovelty shared pools and board select
//  Copyright (C) 2026 Rodimus
//============================================================================

module pacificnovelty_dispatcher
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
    input  logic  [7:0] variant,
    input  logic  [7:0] core_byte,
    input  logic  [7:0] game_flags2,
    output logic        ce_pix,

    input  logic [47:0] in_ports,

    input  logic [24:0] ioctl_addr,
    input  logic  [7:0] ioctl_dout,
    input  logic        ioctl_wr0,

    output logic        ddr_row_req,
    output logic [24:0] ddr_row_addr,
    input  logic [63:0] ddr_row_q,
    input  logic        ddr_row_rdy,
    output logic        ddr_byte_en,
    output logic [24:0] ddr_byte_addr,
    input  logic  [7:0] ddr_byte_q,
    input  logic        ddr_byte_rdy,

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

    output logic signed [15:0] audio_l,
    output logic signed [15:0] audio_r,

    output logic        tape_game,
    output logic        tape_run,
    output logic        tape_on_l,
    output logic        tape_on_r,
    input  logic signed [15:0] tape_l,
    input  logic signed [15:0] tape_r,

    input  logic [15:0] hs_address,
    input  logic  [7:0] hs_data_in,
    output logic  [7:0] hs_data_out,
    input  logic        hs_write
);

wire is_th = variant == 8'd1;
wire is_mf = variant == 8'd2;

/////////////////////////////  Shared CPU / sound chip pool  /////////////////////////////

localparam logic [$bits(chip_pool_pkg::z80r_i_t)-1:0]    Z80R_IDLE    = '0;
localparam logic [$bits(chip_pool_pkg::ay8910_i_t)-1:0]  AY8910_IDLE  = {1'b1, {($bits(chip_pool_pkg::ay8910_i_t)-1){1'b0}}};
localparam logic [$bits(chip_pool_pkg::i8255_i_t)-1:0]   I8255_IDLE   = {1'b1, {($bits(chip_pool_pkg::i8255_i_t)-1){1'b0}}};
localparam logic [$bits(chip_pool_pkg::pic8259_i_t)-1:0] PIC8259_IDLE = {1'b1, {($bits(chip_pool_pkg::pic8259_i_t)-1){1'b0}}};

chip_pool_pkg::z80r_i_t z80r_0_i, z80r_1_i;
chip_pool_pkg::z80r_i_t th_z80r_0_i, th_z80r_1_i;
chip_pool_pkg::z80r_i_t mf_z80r_0_i, mf_z80r_1_i;
chip_pool_pkg::z80r_o_t z80r_0_o, z80r_1_o;
chip_pool_pkg::ay8910_i_t ay8910_0_i, ay8910_1_i, ay8910_2_i, ay8910_3_i;
chip_pool_pkg::ay8910_i_t th_ay8910_0_i, th_ay8910_1_i, th_ay8910_2_i, th_ay8910_3_i;
chip_pool_pkg::ay8910_i_t mf_ay8910_0_i, mf_ay8910_1_i, mf_ay8910_2_i, mf_ay8910_3_i;
chip_pool_pkg::ay8910_o_t ay8910_0_o, ay8910_1_o, ay8910_2_o, ay8910_3_o;
chip_pool_pkg::i8255_i_t i8255_0_i, i8255_1_i;
chip_pool_pkg::i8255_i_t th_i8255_0_i, th_i8255_1_i;
chip_pool_pkg::i8255_i_t mf_i8255_0_i, mf_i8255_1_i;
chip_pool_pkg::i8255_o_t i8255_0_o, i8255_1_o;
chip_pool_pkg::pic8259_i_t pic8259_0_i;
chip_pool_pkg::pic8259_i_t th_pic8259_0_i;
chip_pool_pkg::pic8259_i_t mf_pic8259_0_i;
chip_pool_pkg::pic8259_o_t pic8259_0_o;

assign z80r_0_i = is_th ? th_z80r_0_i : is_mf ? mf_z80r_0_i : Z80R_IDLE;
assign z80r_1_i = is_th ? th_z80r_1_i : is_mf ? mf_z80r_1_i : Z80R_IDLE;
assign ay8910_0_i = is_th ? th_ay8910_0_i : is_mf ? mf_ay8910_0_i : AY8910_IDLE;
assign ay8910_1_i = is_th ? th_ay8910_1_i : is_mf ? mf_ay8910_1_i : AY8910_IDLE;
assign ay8910_2_i = is_th ? th_ay8910_2_i : is_mf ? mf_ay8910_2_i : AY8910_IDLE;
assign ay8910_3_i = is_th ? th_ay8910_3_i : is_mf ? mf_ay8910_3_i : AY8910_IDLE;
assign i8255_0_i = is_th ? th_i8255_0_i : is_mf ? mf_i8255_0_i : I8255_IDLE;
assign i8255_1_i = is_th ? th_i8255_1_i : is_mf ? mf_i8255_1_i : I8255_IDLE;
assign pic8259_0_i = is_th ? th_pic8259_0_i : is_mf ? mf_pic8259_0_i : PIC8259_IDLE;

//   z80r_0     thief: main CPU     mrflea: main CPU
t80sv_z80r #(.WAIT_PIN(1'b1)) z80r_0 (.clk(clk), .i(z80r_0_i), .o(z80r_0_o));

//   z80r_1     mrflea: I/O CPU
t80sv_z80r #(.WAIT_PIN(1'b1)) z80r_1 (.clk(clk), .i(z80r_1_i), .o(z80r_1_o));

//   ay8910_0   thief: PSG D3 (ports 40 / 41)     mrflea: AY1 (inputs on ports A / B)
ay8910sv_fleet #(.PORTA_PINS(1'b1), .PORTB_PINS(1'b1)) ay8910_0 (.clk(clk), .i(ay8910_0_i), .o(ay8910_0_o));

//   ay8910_1   thief: PSG C3 (ports 42 / 43)     mrflea: AY2
ay8910sv_fleet ay8910_1 (.clk(clk), .i(ay8910_1_i), .o(ay8910_1_o));

//   ay8910_2   mrflea: AY3 (DIP switches on ports A / B)
ay8910sv_fleet #(.PORTA_PINS(1'b1), .PORTB_PINS(1'b1)) ay8910_2 (.clk(clk), .i(ay8910_2_i), .o(ay8910_2_o));

//   ay8910_3   mrflea: AY4 (port A in, port B out)
ay8910sv_fleet #(.PORTA_PINS(1'b1)) ay8910_3 (.clk(clk), .i(ay8910_3_i), .o(ay8910_3_o));

//   i8255_0    thief: I/O board B3     mrflea: main PPI
logic [7:0] i8255_0_dout, i8255_0_pa, i8255_0_pb, i8255_0_pc;
i8255 i8255_0
(
    .clk(clk), .reset(i8255_0_i.reset), .cs(i8255_0_i.cs), .rd(i8255_0_i.rd), .wr(i8255_0_i.wr), .a(i8255_0_i.a), .din(i8255_0_i.din),
    .dout(i8255_0_dout), .pa_in(i8255_0_i.pa_in), .pb_in(i8255_0_i.pb_in), .pc_in(i8255_0_i.pc_in),
    .stb_a_n(i8255_0_i.stb_a_n), .ack_a_n(i8255_0_i.ack_a_n), .pc2_n(i8255_0_i.pc2_n),
    .pa_out(i8255_0_pa), .pb_out(i8255_0_pb), .pc_out(i8255_0_pc)
);
assign i8255_0_o.dout   = i8255_0_dout;
assign i8255_0_o.pa_out = i8255_0_pa;
assign i8255_0_o.pb_out = i8255_0_pb;
assign i8255_0_o.pc_out = i8255_0_pc;

//   i8255_1    mrflea: I/O PPI
logic [7:0] i8255_1_dout, i8255_1_pa, i8255_1_pb, i8255_1_pc;
i8255 i8255_1
(
    .clk(clk), .reset(i8255_1_i.reset), .cs(i8255_1_i.cs), .rd(i8255_1_i.rd), .wr(i8255_1_i.wr), .a(i8255_1_i.a), .din(i8255_1_i.din),
    .dout(i8255_1_dout), .pa_in(i8255_1_i.pa_in), .pb_in(i8255_1_i.pb_in), .pc_in(i8255_1_i.pc_in),
    .stb_a_n(i8255_1_i.stb_a_n), .ack_a_n(i8255_1_i.ack_a_n), .pc2_n(i8255_1_i.pc2_n),
    .pa_out(i8255_1_pa), .pb_out(i8255_1_pb), .pc_out(i8255_1_pc)
);
assign i8255_1_o.dout   = i8255_1_dout;
assign i8255_1_o.pa_out = i8255_1_pa;
assign i8255_1_o.pb_out = i8255_1_pb;
assign i8255_1_o.pc_out = i8255_1_pc;

//   pic8259_0  mrflea: interrupts of the I/O CPU
pic8259sv_fleet pic8259_0 (.clk(clk), .i(pic8259_0_i), .o(pic8259_0_o));

//   tms9927_0  thief: video timing
logic        th_vtc_ce, th_vtc_wr, th_vtc_rd;
logic  [3:0] th_vtc_a;
logic  [7:0] th_vtc_din, vtc_dout, vtc_h;
logic  [5:0] vtc_dr;
logic  [3:0] vtc_r;
logic        vtc_hsyn, vtc_vsyn, vtc_hbl, vtc_vbl;
tms9927 tms9927_0
(
    .clk(clk), .rst(reset | ~is_th), .ce(th_vtc_ce), .wr(th_vtc_wr), .rd(th_vtc_rd), .a(th_vtc_a), .din(th_vtc_din), .dout(vtc_dout),
    .h(vtc_h), .dr(vtc_dr), .r(vtc_r), .hsyn(vtc_hsyn), .vsyn(vtc_vsyn), .csyn_n(), .bl(), .crv(), .hbl(vtc_hbl), .vbl(vtc_vbl)
);

/////////////////////////////  Shared ROM blocks  /////////////////////////////

//   index 0          block         size   thief                            mrflea
//   00000 - 0BFFF    rom0          48K    CPU program                      main CPU program
//   0C000 - 0CFFF    rom1          4K     coprocessor PROMs B8, C8         I/O CPU 0000
//   0D000 - 0DFFF    -             -      not stored                       not stored
//   0E000 - 0FFFF    rom1          8K     -                                I/O CPU 2000
//   10000 - 13FFF    rom2          16K    image ROM, even addresses        sprite plane 0
//   14000 - 17FFF    rom3          16K    image ROM, odd addresses         sprite plane 1
//   18000 - 1BFFF    rom4          16K    -                                sprite plane 2
//   1C000 - 1FFFF    rom5          16K    -                                sprite plane 3
//   20000 - 2FFFF    rom6          64K    -                                tiles
logic [15:0] rom0_a, th_rom0_a, mf_rom0_a;
logic [13:0] rom1_a, th_rom1_a, mf_rom1_a;
logic [13:0] rom2_a, th_rom2_a, mf_rom2_a;
logic [13:0] rom3_a, th_rom3_a, mf_rom3_a;
logic [13:0] rom4_a, th_rom4_a, mf_rom4_a;
logic [13:0] rom5_a, th_rom5_a, mf_rom5_a;
logic [15:0] rom6_a, th_rom6_a, mf_rom6_a;
logic  [7:0] rom0_d, rom1_d, rom2_d, rom3_d, rom4_d, rom5_d, rom6_d;

assign rom0_a = is_th ? th_rom0_a : is_mf ? mf_rom0_a : '0;
assign rom1_a = is_th ? th_rom1_a : is_mf ? mf_rom1_a : '0;
assign rom2_a = is_th ? th_rom2_a : is_mf ? mf_rom2_a : '0;
assign rom3_a = is_th ? th_rom3_a : is_mf ? mf_rom3_a : '0;
assign rom4_a = is_th ? th_rom4_a : is_mf ? mf_rom4_a : '0;
assign rom5_a = is_th ? th_rom5_a : is_mf ? mf_rom5_a : '0;
assign rom6_a = is_th ? th_rom6_a : is_mf ? mf_rom6_a : '0;

wire        ld_en   = ioctl_wr0 && ioctl_addr[24:18] == 7'd0;
wire        ld_rom0 = ld_en && ioctl_addr[17:16] == 2'd0;
wire        ld_gfx  = ld_en && ioctl_addr[17:16] == 2'd1;
wire        ld_rom6 = ld_en && ioctl_addr[17:16] == 2'd2;

logic [7:0] rom0_lo_d, rom0_hi_d, rom1_lo_d, rom1_hi_d;
logic       rom0_sel, rom1_sel;

always_ff @(posedge clk) begin
    rom0_sel <= rom0_a[15];
    rom1_sel <= rom1_a[13];
end

assign rom0_d = rom0_sel ? rom0_hi_d : rom0_lo_d;
assign rom1_d = rom1_sel ? rom1_hi_d : rom1_lo_d;

dpram_dc #(.widthad_a(15)) rom0_lo
(
    .clock_a(clk), .address_a(ioctl_addr[14:0]), .data_a(ioctl_dout), .wren_a(ld_rom0 && !ioctl_addr[15]), .q_a(),
    .clock_b(clk), .address_b(rom0_a[14:0]), .data_b(8'd0), .wren_b(1'b0), .q_b(rom0_lo_d)
);
dpram_dc #(.widthad_a(14)) rom0_hi
(
    .clock_a(clk), .address_a(ioctl_addr[13:0]), .data_a(ioctl_dout), .wren_a(ld_rom0 && ioctl_addr[15:14] == 2'd2), .q_a(),
    .clock_b(clk), .address_b(rom0_a[13:0]), .data_b(8'd0), .wren_b(1'b0), .q_b(rom0_hi_d)
);
dpram_dc #(.widthad_a(12)) rom1_lo
(
    .clock_a(clk), .address_a(ioctl_addr[11:0]), .data_a(ioctl_dout), .wren_a(ld_rom0 && ioctl_addr[15:12] == 4'hC), .q_a(),
    .clock_b(clk), .address_b(rom1_a[11:0]), .data_b(8'd0), .wren_b(1'b0), .q_b(rom1_lo_d)
);
dpram_dc #(.widthad_a(13)) rom1_hi
(
    .clock_a(clk), .address_a(ioctl_addr[12:0]), .data_a(ioctl_dout), .wren_a(ld_rom0 && ioctl_addr[15:13] == 3'd7), .q_a(),
    .clock_b(clk), .address_b(rom1_a[12:0]), .data_b(8'd0), .wren_b(1'b0), .q_b(rom1_hi_d)
);
dpram_dc #(.widthad_a(14)) rom2
(
    .clock_a(clk), .address_a(ioctl_addr[13:0]), .data_a(ioctl_dout), .wren_a(ld_gfx && ioctl_addr[15:14] == 2'd0), .q_a(),
    .clock_b(clk), .address_b(rom2_a), .data_b(8'd0), .wren_b(1'b0), .q_b(rom2_d)
);
dpram_dc #(.widthad_a(14)) rom3
(
    .clock_a(clk), .address_a(ioctl_addr[13:0]), .data_a(ioctl_dout), .wren_a(ld_gfx && ioctl_addr[15:14] == 2'd1), .q_a(),
    .clock_b(clk), .address_b(rom3_a), .data_b(8'd0), .wren_b(1'b0), .q_b(rom3_d)
);
dpram_dc #(.widthad_a(14)) rom4
(
    .clock_a(clk), .address_a(ioctl_addr[13:0]), .data_a(ioctl_dout), .wren_a(ld_gfx && ioctl_addr[15:14] == 2'd2), .q_a(),
    .clock_b(clk), .address_b(rom4_a), .data_b(8'd0), .wren_b(1'b0), .q_b(rom4_d)
);
dpram_dc #(.widthad_a(14)) rom5
(
    .clock_a(clk), .address_a(ioctl_addr[13:0]), .data_a(ioctl_dout), .wren_a(ld_gfx && ioctl_addr[15:14] == 2'd3), .q_a(),
    .clock_b(clk), .address_b(rom5_a), .data_b(8'd0), .wren_b(1'b0), .q_b(rom5_d)
);
dpram_dc #(.widthad_a(16)) rom6
(
    .clock_a(clk), .address_a(ioctl_addr[15:0]), .data_a(ioctl_dout), .wren_a(ld_rom6), .q_a(),
    .clock_b(clk), .address_b(rom6_a), .data_b(8'd0), .wren_b(1'b0), .q_b(rom6_d)
);

/////////////////////////////  Shared RAM pool  /////////////////////////////

//   block 0 (4K)        thief: work RAM (port B = hiscore)     mrflea: work RAM (port B = hiscore)
//   blocks 1-4 (16K)    thief: video RAM planes 0-3, both pages
//                       mrflea: 1 = tile code, 2 = tile bank, 3 = sprite RAM, 4 = sprite bank
//   block 5 (8K)        thief: image RAM                       mrflea: sprite line buffers
//   block 6 (2K)        thief: context RAM                     mrflea: I/O CPU RAM
localparam int RAM_BLOCKS = 7;

ram_pool_pkg::pram_i_t [RAM_BLOCKS-1:0] th_pr_i, mf_pr_i, pool_i;
ram_pool_pkg::pram_o_t [RAM_BLOCKS-1:0] pool_o;

assign pool_i = is_th ? th_pr_i : is_mf ? mf_pr_i : '0;

function automatic int ram_aw(input int n);
    case (n)
        0:          ram_aw = 12;
        1, 2, 3, 4: ram_aw = 14;
        5:          ram_aw = 13;
        default:    ram_aw = 11;
    endcase
endfunction

genvar pn;
generate
    for (pn = 0; pn < RAM_BLOCKS; pn = pn + 1) begin : rpool
        localparam int AW = ram_aw(pn);
        dpram_dc #(.widthad_a(AW)) ram
        (
            .clock_a(clk), .address_a(pool_i[pn].a_addr[AW-1:0]), .data_a(pool_i[pn].a_d), .wren_a(pool_i[pn].a_we),
            .q_a(pool_o[pn].a_q),
            .clock_b(clk), .address_b(pool_i[pn].b_addr[AW-1:0]), .data_b(pool_i[pn].b_d), .wren_b(pool_i[pn].b_we),
            .q_b(pool_o[pn].b_q)
        );
    end
endgenerate

/////////////////////////////  Boards  /////////////////////////////

//   thief      variant 1: sharkatt, thief, natodef, natodefa
logic        th_ce, th_hs, th_vs, th_hb, th_vb, th_tape_run, th_tape_l, th_tape_r;
logic  [7:0] th_r, th_g, th_b, th_hs_d;
logic signed [15:0] th_al, th_ar;

thief_board thief
(
    .clk(clk), .reset(reset | ~is_th), .pause(pause), .ce_pix(th_ce), .in_ports(in_ports), .flags2(game_flags2),
    .z80r_0_i(th_z80r_0_i), .z80r_0_o(z80r_0_o), .ay8910_0_i(th_ay8910_0_i), .ay8910_0_o(ay8910_0_o),
    .ay8910_1_i(th_ay8910_1_i), .ay8910_1_o(ay8910_1_o), .i8255_0_i(th_i8255_0_i), .i8255_0_o(i8255_0_o),
    .vtc_ce(th_vtc_ce), .vtc_wr(th_vtc_wr), .vtc_rd(th_vtc_rd), .vtc_a(th_vtc_a), .vtc_din(th_vtc_din), .vtc_dout(vtc_dout),
    .vtc_h(vtc_h), .vtc_dr(vtc_dr), .vtc_r(vtc_r), .vtc_hsyn(vtc_hsyn), .vtc_vsyn(vtc_vsyn), .vtc_hbl(vtc_hbl), .vtc_vbl(vtc_vbl),
    .rom0_a(th_rom0_a), .rom0_d(rom0_d), .rom1_a(th_rom1_a), .rom1_d(rom1_d), .rom2_a(th_rom2_a), .rom2_d(rom2_d), .rom3_a(th_rom3_a), .rom3_d(rom3_d),
    .crt_flip(crt_flip), .h_adj(h_adj), .v_adj(v_adj),
    .video_r(th_r), .video_g(th_g), .video_b(th_b), .video_hs(th_hs), .video_vs(th_vs), .video_hblank(th_hb), .video_vblank(th_vb),
    .tape_run(th_tape_run), .tape_on_l(th_tape_l), .tape_on_r(th_tape_r), .audio_l(th_al), .audio_r(th_ar),
    .hs_address(hs_address), .hs_data_in(hs_data_in), .hs_data_out(th_hs_d), .hs_write(hs_write),
    .pr_i(th_pr_i), .pr_o(pool_o)
);
assign th_z80r_1_i = Z80R_IDLE;
assign th_ay8910_2_i = AY8910_IDLE;
assign th_ay8910_3_i = AY8910_IDLE;
assign th_i8255_1_i = I8255_IDLE;
assign th_pic8259_0_i = PIC8259_IDLE;
assign th_rom4_a = '0;
assign th_rom5_a = '0;
assign th_rom6_a = '0;

//   mrflea     variant 2: mrflea
logic        mf_ce, mf_hs, mf_vs, mf_hb, mf_vb;
logic  [7:0] mf_r, mf_g, mf_b, mf_hs_d;
logic signed [15:0] mf_au;
logic [13:0] mf_spr_a;

mrflea_board mrflea
(
    .clk(clk), .reset(reset | ~is_mf), .pause(pause), .ce_pix(mf_ce), .in_ports(in_ports),
    .z80r_0_i(mf_z80r_0_i), .z80r_0_o(z80r_0_o), .z80r_1_i(mf_z80r_1_i), .z80r_1_o(z80r_1_o),
    .ay8910_0_i(mf_ay8910_0_i), .ay8910_0_o(ay8910_0_o), .ay8910_1_i(mf_ay8910_1_i), .ay8910_1_o(ay8910_1_o),
    .ay8910_2_i(mf_ay8910_2_i), .ay8910_2_o(ay8910_2_o), .ay8910_3_i(mf_ay8910_3_i), .ay8910_3_o(ay8910_3_o),
    .i8255_0_i(mf_i8255_0_i), .i8255_0_o(i8255_0_o), .i8255_1_i(mf_i8255_1_i), .i8255_1_o(i8255_1_o),
    .pic8259_0_i(mf_pic8259_0_i), .pic8259_0_o(pic8259_0_o),
    .rom0_a(mf_rom0_a), .rom0_d(rom0_d), .rom1_a(mf_rom1_a), .rom1_d(rom1_d), .spr_a(mf_spr_a),
    .rom2_d(rom2_d), .rom3_d(rom3_d), .rom4_d(rom4_d), .rom5_d(rom5_d), .rom6_a(mf_rom6_a), .rom6_d(rom6_d),
    .crt_flip(crt_flip), .h_adj(h_adj), .v_adj(v_adj),
    .video_r(mf_r), .video_g(mf_g), .video_b(mf_b), .video_hs(mf_hs), .video_vs(mf_vs), .video_hblank(mf_hb), .video_vblank(mf_vb),
    .audio(mf_au),
    .hs_address(hs_address), .hs_data_in(hs_data_in), .hs_data_out(mf_hs_d), .hs_write(hs_write),
    .pr_i(mf_pr_i), .pr_o(pool_o)
);
assign mf_rom2_a = mf_spr_a;
assign mf_rom3_a = mf_spr_a;
assign mf_rom4_a = mf_spr_a;
assign mf_rom5_a = mf_spr_a;

function automatic logic signed [15:0] sat_add(input logic signed [15:0] x, input logic signed [15:0] y);
    logic signed [16:0] t;
    t = 17'(x) + 17'(y);
    sat_add = t > 17'sd32767 ? 16'sh7FFF : t < -17'sd32768 ? 16'sh8000 : t[15:0];
endfunction

assign tape_game    = is_th;
assign tape_run     = is_th & th_tape_run;
assign tape_on_l    = th_tape_l;
assign tape_on_r    = th_tape_r;
assign ce_pix       = is_th ? th_ce : is_mf ? mf_ce : 1'b0;
assign video_r      = is_th ? th_r : is_mf ? mf_r : 8'd0;
assign video_g      = is_th ? th_g : is_mf ? mf_g : 8'd0;
assign video_b      = is_th ? th_b : is_mf ? mf_b : 8'd0;
assign video_hs     = is_th ? th_hs : is_mf ? mf_hs : 1'b0;
assign video_vs     = is_th ? th_vs : is_mf ? mf_vs : 1'b0;
assign video_hblank = is_th ? th_hb : is_mf ? mf_hb : 1'b1;
assign video_vblank = is_th ? th_vb : is_mf ? mf_vb : 1'b1;
assign audio_l      = is_th ? sat_add(th_al, tape_l >>> 1) : is_mf ? mf_au : 16'sd0;
assign audio_r      = is_th ? sat_add(th_ar, tape_r >>> 1) : is_mf ? mf_au : 16'sd0;
assign hs_data_out  = is_th ? th_hs_d : is_mf ? mf_hs_d : 8'd0;
assign ddr_row_req   = 1'b0;
assign ddr_row_addr  = 25'd0;
assign ddr_byte_en   = 1'b0;
assign ddr_byte_addr = 25'd0;

endmodule
