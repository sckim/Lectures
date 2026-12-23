// Generated Verilog-2001 equivalent of 14_Etc/04_Flipflop/JK_FlipFlop/jk_ff.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_04_Flipflop_JK_FlipFlop_jk_ff_bdf_7f01369d (
    input J,
    input Reset,
    input K,
    input Cp,
    output Q
);
// Reset is the schematic pin /Reset and is active low.
reg q_state;
assign Q = q_state;
always @(posedge Cp or negedge Reset) begin
    if (Reset == 1'b0) q_state <= 1'b0;
    else case ({J, K})
        2'b00: q_state <= q_state;
        2'b01: q_state <= 1'b0;
        2'b10: q_state <= 1'b1;
        2'b11: q_state <= ~q_state;
    endcase
end
endmodule
