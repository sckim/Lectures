module qsch_01_combinational_adder_4bit_7seg_schematics_fulladder (
    input wire A,
    input wire B,
    input wire Cin,
    output wire S,
    output wire Cout
);
    assign S = A ^ B ^ Cin;
    assign Cout = (A & B) | (A & Cin) | (B & Cin);
endmodule
