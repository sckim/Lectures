// DE1_SoC_cpu_top_v2.v: DE1-SoC top-level (pin assignments use the shared .qsf and assign_gpio_pins.tcl)
// KEY0 = reset (active-low), SW0 = speed selection
//   SW0 = 0: approximately 0.75 Hz (div[25]), SW0 = 1: approximately 5.96 Hz (div[22])
// WaveForms controls: JP1 GPIO_0[3] is ORed with SW0; GPIO_0[5] is ANDed with KEY0 (active-low; either input low asserts reset)
// HEX1-0 = OUT port, HEX3-2 = ACC, HEX4 = PC, HEX5 = FSM state
// LEDR[7:0] = ACC, LEDR9 = halted (HLT)
module DE1_SoC_cpu_top (
    input         CLOCK_50,
    input  [3:0]  KEY,
    input  [9:0]  SW,
    input  [5:0]  GPIO_0,          // JP1 expansion pins: [3] substitutes for SW0, [5] substitutes for KEY0 (other bits unused)
    output [9:0]  LEDR,
    output [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5
);
    // ---- Synchronize external (WaveForms) inputs to CLOCK_50 with a two-stage synchronizer ----
    reg [1:0] ext_sw0_s, ext_key0_s;
    always @(posedge CLOCK_50) begin
        ext_sw0_s  <= {ext_sw0_s[0],  GPIO_0[3]};
        ext_key0_s <= {ext_key0_s[0], GPIO_0[5]};
    end

    wire sw0   = SW[0]  | ext_sw0_s[1];     // Fast mode when board SW0 or external GPIO_0[3] is high
    wire key0n = KEY[0] & ext_key0_s[1];    // Active-low: reset when board KEY0 or GPIO_0[5] is low

    // ---- Clock divider ----
    // f(div[n]) = 50 MHz / 2^(n+1)
    reg [25:0] div;
    always @(posedge CLOCK_50) div <= div + 26'd1;
    // Using a clock enable instead of a divided clock as a regular signal is safer,
    // but the divided clock is used as the CPU clock here for a simplified classroom demonstration.
    wire cpu_clk = sw0 ? div[22] : div[25];
    wire rst = ~key0n;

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
