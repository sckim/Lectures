// Generated Verilog-2001 equivalent of 14_Etc/07_Counter/Gray_counter/graycode.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_07_Counter_Gray_counter_graycode_bdf_b3e58867 (
    input CLK,
    output Q2,
    output Q1,
    output Q0
);
reg [2:0] binary;
wire [2:0] gray;
assign gray = binary ^ (binary >> 1);
assign Q2=gray[2]; assign Q1=gray[1]; assign Q0=gray[0];
always @(posedge CLK) begin
    if (binary == 3'b111) binary <= 3'b000;
    else binary <= binary + 1'b1;
end
endmodule
