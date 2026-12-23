//============================================================================
//  board_tb.sv - the real rtl/pacificnovelty_dispatcher.sv driven from C++ (common/mister_sim.h).
//============================================================================
`default_nettype none

module board_tb
(
    input  wire        clk,
    input  wire        reset,
    input  wire  [7:0] in0, in1, in2, in3, in4, in5,
    input  wire        crt_flip,
    input  wire  [7:0] variant,
    input  wire  [7:0] core_byte,
    input  wire  [7:0] flags2,

    input  wire [24:0] ioctl_addr,
    input  wire  [7:0] ioctl_dout,
    input  wire        ioctl_wr0,

    output wire  [7:0] video_r, video_g, video_b,
    output wire        video_hblank, video_vblank,
    output wire        ce_pix,
    output wire        video_hs, video_vs,
    output wire signed [15:0] audio,
    output wire signed [15:0] audio_r,

    output wire [15:0] cpu_addr,
    output wire        cpu_m1
);

    assign cpu_addr = dut.z80r_0_o.a;                                             // pool slot z80r_0: main CPU of every board
    assign cpu_m1   = ~(dut.z80r_0_o.m1_n | dut.z80r_0_o.mreq_n | dut.z80r_0_o.rd_n);

    // DDR3 index-0 image (top level ddr_rom, ROM_DDR = 1); harmless when the dispatcher ties its ddr_* ports off
    wire         row_req, row_rdy, byte_rdy;
    wire  [24:0] row_addr, byte_addr;
    wire  [63:0] row_q;
    wire   [7:0] byte_q;
    ddr_rom_sim ddr
    (
        .clk(clk), .ioctl_wr0(ioctl_wr0), .ioctl_addr(ioctl_addr), .ioctl_dout(ioctl_dout),
        .row_req(row_req), .row_addr(row_addr), .row_q(row_q), .row_rdy(row_rdy),
        .byte_addr(byte_addr), .byte_q(byte_q), .byte_rdy(byte_rdy)
    );

    pacificnovelty_dispatcher dut
    (
        .clk(clk), .reset(reset), .pause(1'b0), .variant(variant), .core_byte(core_byte), .game_flags2(flags2), .ce_pix(ce_pix),
        .in_ports({in5, in4, in3, in2, in1, in0}),
        .ioctl_addr(ioctl_addr), .ioctl_dout(ioctl_dout), .ioctl_wr0(ioctl_wr0),
        .ddr_row_req(row_req), .ddr_row_addr(row_addr), .ddr_row_q(row_q), .ddr_row_rdy(row_rdy),
        .ddr_byte_en(), .ddr_byte_addr(byte_addr), .ddr_byte_q(byte_q), .ddr_byte_rdy(byte_rdy),
        .crt_flip(crt_flip), .h_adj(4'd0), .v_adj(4'd0),
        .video_r(video_r), .video_g(video_g), .video_b(video_b),
        .video_hs(video_hs), .video_vs(video_vs), .video_hblank(video_hblank), .video_vblank(video_vblank),
        .audio_l(audio), .audio_r(audio_r),
        .tape_game(), .tape_run(tape_run), .tape_on_l(tape_on_l), .tape_on_r(tape_on_r), .tape_l(16'sd0), .tape_r(16'sd0),
        .hs_address(16'd0), .hs_data_in(8'd0), .hs_data_out(), .hs_write(1'b0)
    );

    wire tape_run, tape_on_l, tape_on_r;
    reg [2:0] tq = 0;
    always @(posedge clk) begin
        tq <= {tape_run, tape_on_l, tape_on_r};
        if (tq != {tape_run, tape_on_l, tape_on_r}) $display("TAPE run %b talk %b crash %b", tape_run, tape_on_l, tape_on_r);
        if (dut.th_vtc_wr) $display("VTC %h <= %h", dut.th_vtc_a, dut.th_vtc_din);
        if (dut.thief.io_wr_p && dut.thief.a[7:4] == 4'h1) $display("MODE <= %h", dut.thief.dout);
        if (dut.thief.beats[3] && !dut.thief.reset && dut.thief.hb_cnt == 1) $display("WATCHDOG reset");
    end
    int run_px = 0, fr = 0;
    reg hbq = 1, vbq = 1;
    always @(posedge clk) if (ce_pix) begin
        hbq <= video_hblank; vbq <= video_vblank;
        if (video_vblank && !vbq) fr <= fr + 1;
        if (!video_hblank && !video_vblank) run_px <= run_px + 1;
        else begin
            if (run_px != 0 && run_px != 256) $display("ODD LINE %0d px, frame %0d", run_px, fr);
            run_px <= 0;
        end
    end
    // longest time between watchdog writes
    int kick = 0;
    always @(posedge clk) begin
        kick <= dut.thief.out0 ? 0 : kick + 1;
        if (dut.thief.out0 && kick > 24000000) $display("KICK GAP %0d ms, frame %0d", kick / 60000, fr);
    end
endmodule
`default_nettype wire
