// Generated Verilog-2001 equivalent of 14_Etc/07_Counter/4digits using 7447/SixCnt.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_07_Counter_4digits_using_7447_SixCnt_bdf_8a8cf355 (
    input CLK,
    output [2:0] Q
);
reg [2:0] count;
assign Q=count;
always @(posedge CLK) begin
    if (count == 3'd5) count <= 3'd0;
    else count <= count + 1'b1;
end
endmodule
