// Generated Verilog-2001 equivalent of 14_Etc/05_ShiftRegister/shiftreg_74ls74_bdf/74LS74a_1.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_05_ShiftRegister_shiftreg_74ls74_bdf_74LS74a_1_bdf_77ca0377 (
    input D2,
    input CLK3,
    input CLR1,
    input PRE4,
    output Q6,
    output Q5
);
// These six NAND3 gates form one 74LS74-style D flip-flop: async active-low PRE and CLR, D sampled at CLK.
reg q_state;
assign Q5 = q_state;
assign Q6 = ~q_state;
always @(posedge CLK3 or negedge CLR1 or negedge PRE4) begin
    if (PRE4 == 1'b0) q_state <= 1'b1;
    else if (CLR1 == 1'b0) q_state <= 1'b0;
    else q_state <= D2;
end
endmodule
