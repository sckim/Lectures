// Generated Verilog-2001 equivalent of 14_Etc/04_Flipflop/T_FlipFlop/T_ff.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_04_Flipflop_T_FlipFlop_T_ff_bdf_e7aee524 (
    input ClrN,
    input CP,
    input T,
    output Q2
);
reg q_state;
assign Q2 = q_state;
always @(posedge CP or negedge ClrN) begin
    if (ClrN == 1'b0) q_state <= 1'b0;
    else if (T == 1'b1) q_state <= ~q_state;
end
endmodule
