`timescale 1ns/1ps

module config_perif (
	sysrst,
	sysclk,
	cfg_cs,
	rd,
	wr,
	cpu_a0,
	cpu_a1,
	data,
	page_addr_a,
	page_addr_b,
	page_addr_c,
	wr_protect_a,
	wr_protect_b,
	wr_protect_c,
	rom_shadow
);

// Inputs
input sysrst;
input sysclk;
input cfg_cs;
input rd;
input wr;
input cpu_a0;
input cpu_a1;

// Outputs
output [20:14] page_addr_a;
output [20:14] page_addr_b;
output [20:14] page_addr_c;
output wr_protect_a;
output wr_protect_b;
output wr_protect_c;
output rom_shadow;

// Bidis
inout [7:0] data;

// Wires

// Regs
reg [20:14] page_addr_a;
reg [20:14] page_addr_b;
reg [20:14] page_addr_c;
reg wr_protect_a;
reg wr_protect_b;
reg wr_protect_c;
reg rom_shadow;
reg [7:0] data_rd;

// Behavioral
initial begin
	page_addr_a = 7'd0;
	page_addr_b = 7'd0;
	page_addr_c = 7'd0;
	wr_protect_a = 1'b0;
	wr_protect_b = 1'b0;
	wr_protect_c = 1'b0;
	rom_shadow = 1'b0;
	data_rd = 8'd0;
end

always @(posedge sysclk or posedge sysrst) begin
	if (sysrst) begin
		page_addr_a <= 7'd0;
		page_addr_b <= 7'd0;
		page_addr_c <= 7'd0;
		wr_protect_a <= 1'b0;
		wr_protect_b <= 1'b0;
		wr_protect_c <= 1'b0;
		rom_shadow <= 1'b0;
		data_rd <= 8'd0;
	end else begin
		if (wr & cfg_cs) begin
			case ({cpu_a1, cpu_a0})
				2'd0: begin
					page_addr_a = {data[6:0]};
					wr_protect_a = data[7];
				end
				2'd1: begin
					page_addr_b = {data[6:0]};
					wr_protect_b = data[7];
				end
				2'd2: begin
					page_addr_c = {data[6:0]};
					wr_protect_c = data[7];
				end
				2'd3: begin
					rom_shadow = data[0];
				end
			endcase
		end
	end
end

always @(*) begin
	case ({cpu_a1, cpu_a0})
		2'd0:
			data_rd = {wr_protect_a, page_addr_a};
		2'd1:
			data_rd = {wr_protect_b, page_addr_b};
		2'd2:
			data_rd = {wr_protect_c, page_addr_c};
		2'd3:
			data_rd = {7'd0, rom_shadow};
	endcase
end

// Assignments
assign data = (rd & cfg_cs) ? data_rd : 8'bz;

endmodule

