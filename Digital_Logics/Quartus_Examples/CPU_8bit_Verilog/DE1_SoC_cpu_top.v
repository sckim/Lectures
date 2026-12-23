// DE1_SoC_cpu_top.v: DE1-SoC top-level (pin assignments use the shared .qsf)
// KEY0 = reset (active-low), SW0 = speed (0: approximately 3 Hz, 1: approximately 760 Hz)
// HEX1-0 = OUT port, HEX3-2 = ACC, HEX4 = PC, HEX5 = FSM state
// LEDR[7:0] = ACC, LEDR9 = halted (HLT)
module DE1_SoC_cpu_top (
    input         CLOCK_50,
    input  [3:0]  KEY,
    input  [9:0]  SW,
    output [9:0]  LEDR,
    output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5
);
    reg [24:0] div;
    always @(posedge CLOCK_50) div <= div + 25'd1;
    // Using a clock enable instead of a divided clock as a regular signal is safer,
    // but the divided clock is used as the CPU clock here for a simplified classroom demonstration.
    wire cpu_clk = SW[0] ? div[16] : div[24];
    wire rst = ~KEY[0];

    wire [7:0] out_reg, acc, ir;
    wire [3:0] pc;
    wire [1:0] state;
    wire       halted, z;

    cpu_core u_cpu (.clk(cpu_clk), .rst(rst), .out_reg_o(out_reg), .halted(halted),
                    .pc_o(pc), .ir_o(ir), .acc_o(acc), .z_o(z), .state_o(state));

    hex7seg h0 (.d(out_reg[3:0]), .seg(HEX0));
    hex7seg h1 (.d(out_reg[7:4]), .seg(HEX1));
    hex7seg h2 (.d(acc[3:0]),     .seg(HEX2));
    hex7seg h3 (.d(acc[7:4]),     .seg(HEX3));
    hex7seg h4 (.d(pc),           .seg(HEX4));
    hex7seg h5 (.d({2'b00,state}),.seg(HEX5));

    assign LEDR = {halted, 1'b0, acc};
endmodule
