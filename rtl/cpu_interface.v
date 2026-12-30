`timescale 1ns/1ps

module cpu_interface (
	sysrst,
	sysclk,
	cpu_r_w_n,
	cpu_ba,
	cpu_bs,
	clk_e,
	cpu_rd,
	cpu_wr,
	cpu_state_run,
	cpu_state_int_rst,
	cpu_state_sync,
	cpu_state_bus_halt,
	cpu_reset
);

// Inputs
input sysrst;
input sysclk;
input cpu_r_w_n;
input cpu_ba;
input cpu_bs;
input clk_e;

// Outputs
output cpu_rd;
output cpu_wr;
output cpu_state_run;
output cpu_state_int_rst;
output cpu_state_sync;
output cpu_state_bus_halt;
output cpu_reset;

// Wires
wire cpu_wr;
wire cpu_state_run;
wire cpu_state_int_rst;
wire cpu_state_sync;
wire cpu_state_bus_halt;

// Regs
reg cpu_reset;
reg cpu_rd;

// Behavioral
initial begin
	cpu_reset = 1'd0;
	cpu_rd = 1'd0;
end

always @(posedge sysclk or posedge sysrst) begin
	if (sysrst) begin
		cpu_reset <= 1'b1;
		cpu_rd <= 1'b0;
	end else begin
		cpu_reset <= 1'b0;
	end
end

always @(posedge sysclk) begin
	// Need to account for annoying prop delay from E/Q/E_RAW going through 
	// 74HCT125, which fucks with the read margins. Delay is 62.5ns, or
	// 1 cycle sysclk.
	cpu_rd <= ~cpu_ba & cpu_r_w_n & clk_e;
end

// Assignments
assign cpu_wr = ~cpu_ba & ~cpu_r_w_n & clk_e;
assign cpu_state_run = ~cpu_ba & ~cpu_bs;
assign cpu_state_int_rst = ~cpu_ba & cpu_bs;
assign cpu_state_sync = cpu_ba & ~cpu_bs;
assign cpu_state_bus_halt = cpu_ba & cpu_bs;

endmodule
