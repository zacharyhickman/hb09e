`timescale 1ns/1ps

module bus_master (
	sysrst,
	sysclk,
	clk_e,
	clk_q,
	quadrature_start,
	ste_mem_en,
	ste_io_en,
	cpu_r_w_n,
	cpu_state_bus_halt,
	cpu_state_int_rst,
	ste_be,
	datack,
	tfrerr,
	datstb,
	adrstb,
	datstb_out,
	tfrerr_out,
	ste_r_w_n,
	cm0,
	cm1,
	cm2,
	stretch_e,
	bus_err
);

// Inputs
input sysrst;
input sysclk;
input clk_e;
input clk_q;
input quadrature_start;
input ste_mem_en;
input ste_io_en;
input cpu_r_w_n;
input cpu_state_bus_halt;
input cpu_state_int_rst;
input datack;
input tfrerr;
input datstb;

// Outputs
output stretch_e;
output ste_be;
output ste_r_w_n;
output adrstb;
output datstb_out;
output cm2;
output cm1;
output cm0;
output bus_err;
output tfrerr_out;

// Wires
wire start;
wire timeout;
wire ack;
wire tfrerr_out;

// Regs
reg stretch_e;
reg ste_be;
reg ste_be_dly;
reg adrstb;
reg datstb_out;
reg bus_err;
reg [3:0] cnt_timeout;

// Behavioral
initial begin
	stretch_e = 1'b0;
	ste_be = 1'b0;
	adrstb = 1'b0;
	datstb_out = 1'b0;
	bus_err = 1'b0;
	cnt_timeout = 4'd0;
end

always @(posedge sysclk or posedge sysrst) begin
	if (sysrst) begin
		stretch_e <= 1'b0;
		ste_be = 1'b0;
		ste_be_dly = 1'b0;
		adrstb = 1'b0;
		datstb_out = 1'b0;
		bus_err = 1'b0;
		cnt_timeout = 4'd0;
	end else begin
		if (!datstb) begin
			cnt_timeout <= 4'd0;
		end else if (quadrature_start & ~(datack | tfrerr | timeout)) begin
			cnt_timeout <= cnt_timeout + 4'd1;
		end

		if (quadrature_start & ~stretch_e) begin
			stretch_e <= 1'b0;
			ste_be <= 1'b0;
			ste_be_dly <= 1'b0;
			adrstb <= 1'b0;
			datstb_out <= 1'b0;
		end else begin
			if (start) begin
				stretch_e <= 1'b1;
			end else if (datstb & ack) begin
				stretch_e <= 1'b0;
			end

			ste_be <= (ste_be | start) & ~cpu_state_bus_halt;
			// Setup issue on address to ADRSTB; need greater than 35ns so delay it a sysclk
			// cycle (62.5ns).
			ste_be_dly <= ste_be;
			adrstb <= ste_be_dly;
			datstb_out <= ste_be & adrstb & (cpu_r_w_n | ~clk_q);
		end

		if (cpu_state_int_rst) begin
			bus_err <= 1'b0;
		end else if (datstb & ack & stretch_e) begin
			bus_err <= tfrerr | timeout;
		end
	end
end

// Assignments
assign start = clk_e & ~ste_be & (ste_mem_en | ste_io_en) & ~(datack | tfrerr);
assign timeout = &cnt_timeout;
assign tfrerr_out = timeout;
assign ack = datack | tfrerr | timeout;
assign ste_r_w_n = ste_be & cpu_r_w_n;
assign cm2 = 1'b1;
assign cm1 = ~ste_io_en;
assign cm0 = ste_r_w_n;

endmodule
