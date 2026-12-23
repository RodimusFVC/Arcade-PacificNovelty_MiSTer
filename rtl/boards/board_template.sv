//============================================================================
//  board_template.sv - PacificNovelty board template (NOT in files.qip, never compiled).
//  Copyright (C) 2026 Rodimus
//
//  Boards never instantiate a CPU, sound chip, ROM store or board RAM. Drive the pool ports. Copy this file to start a board.
//  Pools: rtl/pacificnovelty_dispatcher.sv (chip_pool_pkg slots, Shared ROM blocks, Shared RAM pool rpool).
//  Boards go in rtl/boards/<board>/; replace the board's tie-off in the dispatcher.
//  Slot / block users: the maps in the dispatcher and the Pool contract note. Unused slots stay at the idle values below.
//  flags2 (game-ID byte 3): [0] coprocessor board fitted, [1] NATO CPU board rev 3.
//  CRT Flip is mandatory: crt_flip mirrors the picture 180 degrees inside the board (HDMI follows).
//============================================================================

module board_template
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
    output logic        ce_pix,

    input  logic [47:0] in_ports,

    input  logic  [7:0] flags2,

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
    output logic [13:0] rom2_a,
    input  logic  [7:0] rom2_d,
    output logic [13:0] rom3_a,
    input  logic  [7:0] rom3_d,
    output logic [13:0] rom4_a,
    input  logic  [7:0] rom4_d,
    output logic [13:0] rom5_a,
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

    output logic signed [15:0] audio_l,
    output logic signed [15:0] audio_r,

    input  logic [15:0] hs_address,
    input  logic  [7:0] hs_data_in,
    output logic  [7:0] hs_data_out,
    input  logic        hs_write,

    output ram_pool_pkg::pram_i_t [6:0] pr_i,
    input  ram_pool_pkg::pram_o_t [6:0] pr_o
);

assign ce_pix       = 1'b0;
assign rom0_a       = '0;
assign rom1_a       = '0;
assign rom2_a       = '0;
assign rom3_a       = '0;
assign rom4_a       = '0;
assign rom5_a       = '0;
assign rom6_a       = '0;
assign z80r_0_i     = '0;
assign z80r_1_i     = '0;
assign ay8910_0_i   = {1'b1, {($bits(chip_pool_pkg::ay8910_i_t)-1){1'b0}}};
assign ay8910_1_i   = {1'b1, {($bits(chip_pool_pkg::ay8910_i_t)-1){1'b0}}};
assign ay8910_2_i   = {1'b1, {($bits(chip_pool_pkg::ay8910_i_t)-1){1'b0}}};
assign ay8910_3_i   = {1'b1, {($bits(chip_pool_pkg::ay8910_i_t)-1){1'b0}}};
assign i8255_0_i   = {1'b1, {($bits(chip_pool_pkg::i8255_i_t)-1){1'b0}}};
assign i8255_1_i   = {1'b1, {($bits(chip_pool_pkg::i8255_i_t)-1){1'b0}}};
assign pic8259_0_i   = {1'b1, {($bits(chip_pool_pkg::pic8259_i_t)-1){1'b0}}};
assign video_r      = 8'd0;
assign video_g      = 8'd0;
assign video_b      = 8'd0;
assign video_hs     = 1'b0;
assign video_vs     = 1'b0;
assign video_hblank = 1'b1;
assign video_vblank = 1'b1;
assign audio_l      = 16'sd0;
assign audio_r      = 16'sd0;
assign hs_data_out  = 8'd0;
assign pr_i         = '0;

endmodule
