// Generated Verilog-2001 equivalent of 14_Etc/04_Flipflop/JK_FlipFlop/JK_FlipFlop_jkff.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_04_Flipflop_JK_FlipFlop_JK_FlipFlop_jkff_bdf_55495034 (
    input J,
    input K,
    input CP,
    input ClrN,
    output Q
);
reg q_state;
assign Q = q_state;
always @(posedge CP or negedge ClrN) begin
    if (ClrN == 1'b0) q_state <= 1'b0;
    else case ({J, K})
        2'b00: q_state <= q_state;
        2'b01: q_state <= 1'b0;
        2'b10: q_state <= 1'b1;
        2'b11: q_state <= ~q_state;
    endcase
end
endmodule
