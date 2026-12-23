// Generated Verilog-2001 equivalent of 14_Etc/05_ShiftRegister/shiftreg_74ls74_bdf/74LS74b_2.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_05_ShiftRegister_shiftreg_74ls74_bdf_74LS74b_2_bdf_a09a41ce (
    input D12b,
    input CLK11b,
    input CLR13b,
    input PRE10b,
    output Q8b,
    output Q9b
);
// These six NAND3 gates form one 74LS74-style D flip-flop: async active-low PRE and CLR, D sampled at CLK.
reg q_state;
assign Q8b = ~q_state;
assign Q9b = q_state;
always @(posedge CLK11b or negedge CLR13b or negedge PRE10b) begin
    if (PRE10b == 1'b0) q_state <= 1'b1;
    else if (CLR13b == 1'b0) q_state <= 1'b0;
    else q_state <= D12b;
end
endmodule
