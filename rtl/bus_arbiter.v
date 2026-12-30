`timescale 1ns/1ps

module bus_arbiter (
	sysrst,
	sysclk,
	busrq0_presync,
	busrq1_presync,
	datack_presync,
	tfrerr_presync,
	datstb_presync,
	cpu_state_bus_halt,
	busak0,
	busak1,
	datack,
	tfrerr,
	datstb,
	cpu_halt,
	arb_en
);

// Inputs
input sysrst;
input sysclk;
input cpu_state_bus_halt;
input busrq0_presync;
input busrq1_presync;
input datack_presync;
input tfrerr_presync;
input datstb_presync;

// Outputs
output busak0;
output busak1;
output datack;
output tfrerr;
output datstb;
output cpu_halt;
output arb_en;

// Wires
wire datack;
wire tfrerr;
wire cpu_halt;

// Regs
reg arb_en;
reg busak0;
reg busak1;
reg [1:0] busrq0_sync;
reg [1:0] busrq1_sync;
reg [1:0] datack_sync;
reg [1:0] tfrerr_sync;
reg [1:0] datstb_sync;

// Behavioral
initial begin
	arb_en = 1'b0;
	busak0 = 1'b0;
	busak1 = 1'b0;
	busrq0_sync = 2'd0;
	busrq1_sync = 2'd0;
	datack_sync = 2'd0;
	tfrerr_sync = 2'd0;
	datstb_sync = 2'd0;
end

always @(posedge sysclk or posedge sysrst) begin
	if (sysrst) begin
		arb_en <= 1'b0;
		busak0 <= 1'b0;
		busak1 <= 1'b0;
		busrq0_sync <= 2'd0;
		busrq1_sync <= 2'd0;
		datack_sync <= 2'd0;
		tfrerr_sync <= 2'd0;
		datstb_sync <= 2'd0;
	end else begin
		arb_en <= 1'b1;

		// 2-stage sync to prevent async signal funny business on sysclk edges.
		datack_sync <= {datack_sync[0], datack_presync};
		tfrerr_sync <= {tfrerr_sync[0], tfrerr_presync};
		datstb_sync <= {datstb_sync[0], datstb_presync};

		// Busrq sync delayed until arb_en is asserted, which drives OE on bus
		// buffer these signals feed through.
		if (arb_en) begin
			busrq0_sync <= {busrq0_sync[0], busrq0_presync};
			busrq1_sync <= {busrq1_sync[0], busrq1_presync};
		end else begin
			busrq0_sync <= 2'd0;
			busrq1_sync <= 2'd0;
		end

		busak0 <= busrq0_sync[1] & (busak0 | (cpu_state_bus_halt & ~busak1));
		busak1 <= busrq1_sync[1] & (busak1 | (cpu_state_bus_halt & ~busak0 & ~busrq0_sync[1]));
	end
end

// Assignments
assign datack = datack_sync[1];
assign tfrerr = tfrerr_sync[1];
assign datstb = datstb_sync[1];
assign cpu_halt = busrq0_sync[1] | busrq1_sync[1];

endmodule
