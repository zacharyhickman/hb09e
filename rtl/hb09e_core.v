`timescale 1ns/1ps

// module: hb09e_core
// author: zhickman
module hb09e_core (
	acia_cs_n, // pin 57
	adrstb_n, // pin 16
	arb_en_n, // pin 12
	busak0_n, // pin 33
	busak1_n, // pin 29
	busrq0_n, // pin 34
	busrq1_n, // pin 30
	clk_e, // pin 68
	clk_e_raw,  // pin 51
	clk_q, // pin 69
	cm0, // pin 24
	cm1, // pin 22
	cm2, // pin 20
	cpu_a0, // pin 5
	cpu_a1, // pin 44
	cpu_a7, // pin 46
	cpu_a8, // pin 17
	cpu_a9, // pin 15
	cpu_a10, // pin 10
	cpu_a11, // pin 50
	cpu_a12, // pin 11
	cpu_a13, // pin 8
	cpu_a14, // pin 4
	cpu_a15, // pin 63
	cpu_avma, // pin 73
	cpu_ba, // pin 70
	cpu_bs, // pin 74
	cpu_halt_n, // pin 75
	cpu_nmi_n, // pin 77
	cpu_r_w_n, // pin 67
	cpu_reset_n, // pin 61
	d0, // pin 39
	d1, // pin 41
	d2, // pin 45
	d3, // pin 49
	d4, // pin 54
	d5, // pin 55
	d6, // pin 56
	d7, // pin 58
	datack_n, // pin 28
	datstb_n, // pin 21
	datstb_out_n, // pin 18
	ext_a14, // pin 6
	ext_a15, // pin 79
	ext_a16, // pin 37
	ext_a17, // pin 36
	ext_a18, // pin 48
	ext_a19, // pin 27
	pia_cs_n, // pin 52
	ram_cs_n, // pin 64
	rd_n, // pin 80
	rom_cs_n, // pin 76
	ste_be_n, // pin 31
	ste_r_w_n, // pin 35
	sysclk, // pin 83
	sysrst_n, // pin 1
	tfrerr_n, // pin 25
	tfrerr_out_n, // pin 40
	tmr_cs_n, // pin 60
	wr_n // pin 65
);

// Inputs
input cpu_avma;
input cpu_ba;
input cpu_bs;
input cpu_r_w_n;
input cpu_a0;
input cpu_a1;
input cpu_a7;
input cpu_a8;
input cpu_a9;
input cpu_a10;
input cpu_a11;
input cpu_a12;
input cpu_a13;
input cpu_a14;
input cpu_a15;
input busrq0_n;
input busrq1_n;
input datack_n;
input datstb_n;
input sysrst_n;
input tfrerr_n;
input sysclk;

// Outputs
output acia_cs_n;
output arb_en_n;
output clk_e;
output clk_e_raw;
output cpu_halt_n;
output pia_cs_n;
output clk_q;
output ram_cs_n;
output rd_n;
output cpu_reset_n;
output rom_cs_n;
output ext_a14;
output ext_a15;
output ext_a16;
output ext_a17;
output ext_a18;
output ext_a19;
output adrstb_n;
output ste_be_n;
output busak0_n;
output busak1_n;
output cm0;
output cm1;
output cm2;
output datstb_out_n;
output cpu_nmi_n;
output ste_r_w_n;
output tfrerr_out_n;
output tmr_cs_n;
output wr_n;

// Bi-dirs
inout d0;
inout d1;
inout d2;
inout d3;
inout d4;
inout d5;
inout d6;
inout d7;

// Wires
wire [15:0] cpu_addr;
wire [5:0] ext_addr;

wire busrq0_presync;
wire busrq1_presync;
wire datack_presync;
wire tfrerr_presync;
wire datstb_presync;
wire sysrst;

wire acia_cs;
wire arb_en;
wire cpu_halt;
wire pia_cs;
wire ram_cs;
wire rd;
wire cpu_reset;
wire rom_cs;
wire adrstb;
wire ste_be;
wire busak0;
wire busak1;
wire datstb_out;
wire cpu_nmi;
wire tfrerr_out;
wire tmr_cs;
wire wr;

wire cpu_state_run;
wire cpu_state_int_rst;
wire cpu_state_bus_halt;
wire datack;
wire tfrerr;
wire datstb;
wire stretch_e;
wire quadrature_start;
wire ste_mem_en;
wire ste_io_en;
wire cfg_cs;
wire [20:14] page_addr_a;
wire [20:14] page_addr_b;
wire [20:14] page_addr_c;
wire wr_protect_a;
wire wr_protect_b;
wire wr_protect_c;
wire rom_shadow;

// Instances
bus_arbiter bus_arbiter_inst (
	.sysrst(sysrst), // input
	.sysclk(sysclk), // input
	.busrq0_presync(busrq0_presync), // input
	.busrq1_presync(busrq1_presync), // input
	.datack_presync(datack_presync), // input
	.tfrerr_presync(tfrerr_presync), // input
	.datstb_presync(datstb_presync), // input
	.cpu_state_bus_halt(cpu_state_bus_halt), // input
	.busak0(busak0), // output
	.busak1(busak1), // output
	.datack(datack), // output
	.tfrerr(tfrerr), // output
	.datstb(datstb), // output
	.cpu_halt(cpu_halt), // output
	.arb_en(arb_en) // output
);

bus_master bus_master_inst (
	.sysrst(sysrst), // input
	.sysclk(sysclk), // input
	.clk_e(clk_e), // input
	.clk_q(clk_q), // input
	.quadrature_start(quadrature_start), // input
	.ste_mem_en(ste_mem_en), // input
	.ste_io_en(ste_io_en), // input
	.cpu_r_w_n(cpu_r_w_n), // input
	.cpu_state_bus_halt(cpu_state_bus_halt), // input
	.cpu_state_int_rst(cpu_state_int_rst), // input
	.datack(datack), // input
	.tfrerr(tfrerr), // input
	.datstb(datstb), // input
	.ste_be(ste_be), // output
	.adrstb(adrstb), // output
	.datstb_out(datstb_out), // output
	.tfrerr_out(tfrerr_out), // output
	.ste_r_w_n(ste_r_w_n), // output
	.cm0(cm0), // output
	.cm1(cm1), // output 
	.cm2(cm2), // output
	.stretch_e(stretch_e), // output
	.bus_err(cpu_nmi) // output
);

quad_clk_gen quad_clk_gen_inst (
	.sysrst(sysrst), // input
	.sysclk(sysclk), // input
	.stretch_e(stretch_e), // input
	.clk_e(clk_e), // output
	.clk_e_raw(clk_e_raw), // output
	.clk_q(clk_q), // output
	.quadrature_start(quadrature_start) // output
);

cpu_interface cpu_interface_inst (
	.sysrst(sysrst), // input
	.sysclk(sysclk), // input
	.cpu_r_w_n(cpu_r_w_n), // input
	.cpu_ba(cpu_ba), // input
	.cpu_bs(cpu_bs), // input
	.clk_e(clk_e), // input
	.cpu_rd(rd), // output
	.cpu_wr(wr), // output
	.cpu_state_run(cpu_state_run), // output
	.cpu_state_int_rst(cpu_state_int_rst), // output
	.cpu_state_sync(), // output
	.cpu_state_bus_halt(cpu_state_bus_halt), // output
	.cpu_reset(cpu_reset) // output
);

addr_decode addr_decode_inst (
	.page_addr_a(page_addr_a), // input 
	.page_addr_b(page_addr_b), // input 
	.page_addr_c(page_addr_c), // input 
	.wr_protect_a(wr_protect_a), // input
	.wr_protect_b(wr_protect_b), // input
	.wr_protect_c(wr_protect_c), // input
	.rom_shadow(rom_shadow), // input
	.cpu_r_w_n(cpu_r_w_n), // input
	.cpu_addr(cpu_addr), // input
	.cpu_state_run(cpu_state_run), // input
	.cpu_state_int_rst(cpu_state_int_rst), // input
	.acia_cs(acia_cs), // output
	.cfg_cs(cfg_cs), // output 
	.pia_cs(pia_cs), // output
	.ram_cs(ram_cs), // output
	.rom_cs(rom_cs), // output
	.tmr_cs(tmr_cs), // output
	.ste_mem_en(ste_mem_en), // output
	.ste_io_en(ste_io_en), // output
	.ext_addr(ext_addr) // output
);

config_perif config_perif_inst (
	.sysrst(sysrst), // input
	.sysclk(sysclk), // input
	.cfg_cs(cfg_cs), // input
	.rd(rd), // input
	.wr(wr), // input
	.cpu_a0(cpu_a0), // input
	.cpu_a1(cpu_a1), // input
	.data({d7, d6, d5, d4, d3, d2, d1, d0}), // inout
	.page_addr_a(page_addr_a), // output
	.page_addr_b(page_addr_b), // output
	.page_addr_c(page_addr_c), // output
	.wr_protect_a(wr_protect_a), // output
	.wr_protect_b(wr_protect_b), // output
	.wr_protect_c(wr_protect_c), // output
	.rom_shadow(rom_shadow) // output
);

// Assignments
assign cpu_addr = {cpu_a15, cpu_a14, cpu_a13, cpu_a12, cpu_a11, cpu_a10, cpu_a9, cpu_a8, cpu_a7, 5'b00000, cpu_a1, cpu_a0};
assign {ext_a19, ext_a18, ext_a17, ext_a16, ext_a15, ext_a14} = ext_addr;

assign busrq0_presync = ~busrq0_n;
assign busrq1_presync = ~busrq1_n;
assign datack_presync = ~datack_n;
assign datstb_presync = ~datstb_n;
assign sysrst = ~sysrst_n;
assign tfrerr_presync = ~tfrerr_n;

assign acia_cs_n = ~acia_cs;
assign arb_en_n = ~arb_en;
assign cpu_halt_n = ~cpu_halt;
assign pia_cs_n = ~pia_cs;
assign ram_cs_n = ~ram_cs;
assign rd_n = ~rd;
assign cpu_reset_n = ~cpu_reset;
assign rom_cs_n = ~rom_cs;
assign adrstb_n = ~adrstb;
assign ste_be_n = ~ste_be;
assign busak0_n = ~busak0;
assign busak1_n = ~busak1;
assign datstb_out_n = ~datstb_out;
assign cpu_nmi_n = ~cpu_nmi;
assign tfrerr_out_n = ~tfrerr_out;
assign tmr_cs_n = ~tmr_cs;
assign wr_n = ~wr;

endmodule
