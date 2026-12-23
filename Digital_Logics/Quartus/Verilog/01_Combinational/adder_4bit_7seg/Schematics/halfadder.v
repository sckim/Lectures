module qsch_01_combinational_adder_4bit_7seg_schematics_halfadder (
    input wire A0,
    input wire B0,
    output wire Carry,
    output wire Sum
);
    assign Carry = A0 & B0;
    assign Sum = A0 ^ B0;
endmodule
