// Generated Verilog-2001 equivalent of 14_Etc/05_ShiftRegister/shiftreg_74ls74_bdf/74LS74a_2.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_05_ShiftRegister_shiftreg_74ls74_bdf_74LS74a_2_bdf_9ce3ed87 (
    input D12,
    input CLK11,
    input CLR13,
    input PRE10,
    output Q8,
    output Q9
);
// These six NAND3 gates form one 74LS74-style D flip-flop: async active-low PRE and CLR, D sampled at CLK.
reg q_state;
assign Q8 = ~q_state;
assign Q9 = q_state;
always @(posedge CLK11 or negedge CLR13 or negedge PRE10) begin
    if (PRE10 == 1'b0) q_state <= 1'b1;
    else if (CLR13 == 1'b0) q_state <= 1'b0;
    else q_state <= D12;
end
endmodule
