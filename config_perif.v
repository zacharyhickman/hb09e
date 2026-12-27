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
	page_addr_c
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

// Bidis
inout [7:0] data;

// Wires

// Regs
reg [20:14] page_addr_a;
reg [20:14] page_addr_b;
reg [20:14] page_addr_c;
reg [7:0] data_rd;

// Behavioral
always @(posedge sysclk or posedge sysrst) begin
	if (sysrst) begin
		page_addr_a <= 7'd0;
		page_addr_b <= 7'd0;
		page_addr_c <= 7'd0;
	end else begin
		if (wr & cfg_cs) begin
			case ({cpu_a1, cpu_a0})
				2'd0:
					{page_addr_a} = {data[6:0]};
				2'd1:
					{page_addr_b} = {data[6:0]};
				2'd2:
					{page_addr_c} = {data[6:0]};
				default:
					; // no-op
			endcase
		end
	end
end

always @(*) begin
	case ({cpu_a1, cpu_a0})
		2'd0:
			data_rd = {1'b0, page_addr_a};
		2'd1:
			data_rd = {1'b0, page_addr_b};
		2'd2:
			data_rd = {1'b0, page_addr_c};
		default:
			data_rd = 8'd0;		
	endcase
end

// Assignments
assign data = (rd & cfg_cs) ? data_rd : 8'bz;

endmodule

