`timescale 1ns/1ps

module bus_interface (
	sysclk,
	ste_acc,
	clk_e,
	cm0,
	cm1,
	cm2,
	adrstb,
	datstb,
	cpu_mrdy
);

input sysclk;
input ste_acc;
input clk_e;

output cm0;
output cm1;
output cm2;
output adrstb;
output datstb;
output cpu_mrdy;

endmodule
