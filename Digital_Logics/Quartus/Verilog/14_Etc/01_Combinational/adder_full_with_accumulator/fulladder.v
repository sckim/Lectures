// Generated Verilog-2001 equivalent of 14_Etc/01_Combinational/adder_full_with_accumulator/fulladder.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_01_Combinational_adder_full_with_accumulator_fulladder_bdf_bca43e50 (
    input Cin,
    input X,
    input Y,
    output Sum,
    output Cout
);
assign Sum = X ^ Y ^ Cin;
assign Cout = (X & Y) | (Cin & (X ^ Y));
endmodule
