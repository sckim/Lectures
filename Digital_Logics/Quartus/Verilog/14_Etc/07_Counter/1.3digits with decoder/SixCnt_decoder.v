// Generated Verilog-2001 equivalent of 14_Etc/07_Counter/1.3digits with decoder/SixCnt_decoder.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_07_Counter_1_3digits_with_decoder_SixCnt_decoder_bdf_060f2160 (
    input CLK,
    output [2:0] Q
);
reg [2:0] count;
assign Q=count;
always @(posedge CLK) begin
    if (count == 3'd5) count <= 3'd0;
    else count <= count + 1'd1;
end
endmodule
