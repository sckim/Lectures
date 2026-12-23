// Generated Verilog-2001 equivalent of 14_Etc/05_ShiftRegister/shiftreg_74ls74_bdf/74LS74b_1.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_05_ShiftRegister_shiftreg_74ls74_bdf_74LS74b_1_bdf_3ea4d2ec (
    input D2b,
    input CLK3b,
    input CLR1b,
    input PRE4b,
    output Q6b,
    output Q5b
);
// These six NAND3 gates form one 74LS74-style D flip-flop: async active-low PRE and CLR, D sampled at CLK.
reg q_state;
assign Q5b = q_state;
assign Q6b = ~q_state;
always @(posedge CLK3b or negedge CLR1b or negedge PRE4b) begin
    if (PRE4b == 1'b0) q_state <= 1'b1;
    else if (CLR1b == 1'b0) q_state <= 1'b0;
    else q_state <= D2b;
end
endmodule
