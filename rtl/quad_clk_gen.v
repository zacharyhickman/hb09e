`timescale 1ns/1ps

module quad_clk_gen (
	sysrst,
	sysclk,
	stretch_e,
	clk_e,
	clk_e_raw,
	clk_q,
	quadrature_start
);

// Inputs
input sysrst;
input sysclk;
input stretch_e;

// Outputs
output clk_e;
output clk_e_raw;
output clk_q;
output quadrature_start;

// Wire
wire quadrature_start;

// Regs
reg clk_e;
reg clk_e_raw;
reg clk_q;
reg [2:0] cnt;

// Behavioral
initial begin
	clk_e = 1'b0;
	clk_e_raw = 1'b0;
	clk_q = 1'b0;
	cnt = 3'd0;
end

always @(posedge sysclk or posedge sysrst) begin
	if (sysrst) begin
		clk_e <= 1'b0;
		clk_e_raw <= 1'b0;
		clk_q <= 1'b0;
		cnt <= 3'd0;
	end else begin
		cnt <= cnt + 3'b1;

		if (cnt[1:0] == 2'b00) begin
			clk_e_raw <= cnt[2];
		end

		case (cnt)
			3'b000: begin
				if (!stretch_e) clk_e <= 1'b0;
			end
			3'b010: begin
				if (!clk_e) clk_q <= 1'b1;
			end
			3'b100:	clk_e <= 1'b1;
			3'b110:	clk_q <= 1'b0;
		endcase
	end
end

// Assignments
assign quadrature_start = (cnt == 3'b000);

endmodule
