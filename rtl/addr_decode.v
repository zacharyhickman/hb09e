`timescale 1ns/1ps

module addr_decode (
	wr_protect_a,
	wr_protect_b,
	wr_protect_c,
	page_addr_a,
	page_addr_b,
	page_addr_c,
	rom_shadow,
	cpu_addr,
	cpu_r_w_n,
	cpu_state_run,
	cpu_state_int_rst,
	acia_cs,
	cfg_cs,
	pia_cs,
	ram_cs,
	rom_cs,
	tmr_cs,
	ste_mem_en,
	ste_io_en,
	ext_addr
);

// Inputs
input wr_protect_a;
input wr_protect_b;
input wr_protect_c;
input [20:14] page_addr_a;
input [20:14] page_addr_b;
input [20:14] page_addr_c;
input rom_shadow;
input [15:0] cpu_addr;
input cpu_state_run;
input cpu_state_int_rst;
input cpu_r_w_n;

// Outputs
output acia_cs;
output cfg_cs;
output pia_cs;
output ram_cs;
output rom_cs;
output tmr_cs;
output ste_mem_en;
output ste_io_en;
output [19:14] ext_addr;

// Wires

// Regs
reg acia_cs;
reg cfg_cs;
reg pia_cs;
reg ram_cs;
reg rom_cs;
reg tmr_cs;
reg ste_mem_en;
reg ste_io_en;
reg [19:14] ext_addr;

// Behavioral
initial begin
	acia_cs = 1'd0;
	cfg_cs = 1'd0;
	pia_cs = 1'd0;
	ram_cs = 1'd0;
	rom_cs = 1'd0;
	tmr_cs = 1'd0;
	ste_mem_en = 1'd0;
	ste_io_en = 1'd0;
	ext_addr = 6'd0;
end

always @(*) begin
	acia_cs = 1'b0;
	cfg_cs = 1'b0;
	pia_cs = 1'b0;
	ram_cs = 1'b0;
	rom_cs = 1'b0;
	tmr_cs = 1'b0;
	ste_mem_en = 1'b0;
	ste_io_en = 1'b0;
	ext_addr = 6'b000000;

	if (cpu_state_run | cpu_state_int_rst) begin
		if (cpu_addr >= 16'h0000 && cpu_addr <= 16'h3FFF) begin
			ram_cs = ~page_addr_a[20] & (cpu_r_w_n | ~wr_protect_a);
			ste_mem_en = page_addr_a[20] & (cpu_r_w_n | ~wr_protect_a);
			ext_addr = page_addr_a[19:14];
		end else if (cpu_addr >= 16'h4000 && cpu_addr <= 16'h7FFF) begin
			ram_cs = ~page_addr_b[20] & (cpu_r_w_n | ~wr_protect_b);
			ste_mem_en = page_addr_b[20] & (cpu_r_w_n | ~wr_protect_b);
			ext_addr = page_addr_b[19:14];
		end else if (cpu_addr >= 16'h8000 && cpu_addr <= 16'hBFFF) begin
			ram_cs = ~page_addr_c[20] & (cpu_r_w_n | ~wr_protect_c);
			ste_mem_en = page_addr_c[20] & (cpu_r_w_n | ~wr_protect_c);
			ext_addr = page_addr_c[19:14];
		end else if (cpu_addr >= 16'hC000 && cpu_addr <= 16'hDDFF) begin
			ram_cs = 1'b1; // 8KB - 512B
			ext_addr = 6'b011111;
		end else if (cpu_addr >= 16'hDE00 && cpu_addr <= 16'hDE7F) begin
			pia_cs = 1'b1; // 128B
		end else if (cpu_addr >= 16'hDE80 && cpu_addr <= 16'hDEFF) begin
			tmr_cs = 1'b1; // 128B
		end else if (cpu_addr >= 16'hDF00 && cpu_addr <= 16'hDF7F) begin
			acia_cs = 1'b1; // 128B
		end else if (cpu_addr >= 16'hDF80 && cpu_addr <= 16'hDFFF) begin
			cfg_cs = 1'b1; // 128B
		end else if (cpu_addr >= 16'hE000 && cpu_addr <= 16'hEFFF) begin
			ste_io_en = 1'b1; // 4KB
		end else if (cpu_addr >= 16'hF000 && cpu_addr <= 16'hFFFF) begin
			// 4KB
			rom_cs = cpu_r_w_n & ~rom_shadow;
			ram_cs = ~cpu_r_w_n | rom_shadow;
			ext_addr = 6'b011111;
		end
	end
end

// Assignments

endmodule
