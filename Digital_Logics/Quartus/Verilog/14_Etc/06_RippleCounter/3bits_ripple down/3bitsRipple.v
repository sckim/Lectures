// Generated Verilog-2001 equivalent of 14_Etc/06_RippleCounter/3bits_ripple down/3bitsRipple.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_06_RippleCounter_3bits_ripple_down_3bitsRipple_bdf_971bbeb4 (
    input ClrN,
    input Clk,
    output [2:0] Q
);
reg [2:0] count;
assign Q = count;
always @(negedge Clk or negedge ClrN) begin
    if (ClrN == 1'b0) count <= 3'b111;
    else count <= count - 1'b1;
end
endmodule
