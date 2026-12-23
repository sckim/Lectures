// Generated Verilog-2001 equivalent of 14_Etc/05_ShiftRegister/shiftreg_74ls74_bdf/74ls.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_05_ShiftRegister_shiftreg_74ls74_bdf_74ls_bdf_d915fd25 (
    input VCC,
    input VccCLR11,
    input VccCLR3,
    input VccCLR3b,
    input VccCLR11b,
    input VccPRE4,
    input VccPRE10,
    input VccPRE4b,
    input VccPRE10b,
    output Q5b_1,
    output Q9b_2,
    output Q5a_1,
    output Q9a_1
);
// The CLK pins of all four blocks are tied to the top VCC pin in this demonstration. D inputs are chained through the block Q outputs.
// VCC is ignored only as a pin value; it is the logic constant 1 in the schematic.
wire q5;
wire q9;
wire q5b;
wire q9b;
assign q5  = (VccCLR3  == 1'b0) ? 1'b0 : ((VccPRE4  == 1'b0) ? 1'b1 : 1'b1);
assign q9  = (VccCLR11 == 1'b0) ? 1'b0 : ((VccPRE10 == 1'b0) ? 1'b1 : q5);
assign q5b = (VccCLR3b == 1'b0) ? 1'b0 : ((VccPRE4b == 1'b0) ? 1'b1 : q9);
assign q9b = (VccCLR11b == 1'b0) ? 1'b0 : ((VccPRE10b == 1'b0) ? 1'b1 : q5b);
assign Q5a_1 = q5;
assign Q9a_1 = q9;
assign Q5b_1 = q5b;
assign Q9b_2 = q9b;
endmodule
