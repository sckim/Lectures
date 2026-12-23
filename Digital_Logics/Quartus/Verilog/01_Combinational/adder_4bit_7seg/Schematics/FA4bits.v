module qsch_01_combinational_adder_4bit_7seg_schematics_fa4bits (
    input wire [3:0] A,
    input wire [3:0] B,
    output wire [4:0] S,
    output wire [7:0] LEDR
);
    wire [4:0] full_sum;

    assign full_sum = {1'b0, A} + {1'b0, B};
    assign S = full_sum;
    assign LEDR = {B, A};
endmodule
