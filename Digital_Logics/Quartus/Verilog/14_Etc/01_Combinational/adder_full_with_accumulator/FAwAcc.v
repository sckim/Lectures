// Generated Verilog-2001 equivalent of 14_Etc/01_Combinational/adder_full_with_accumulator/FAwAcc.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_01_Combinational_adder_full_with_accumulator_FAwAcc_bdf_8cd45e2c (
    input clk,
    input Ad,
    input ClrN,
    input [2:0] Y,
    output [2:0] X
);
reg [2:0] acc;
assign X = acc;
always @(posedge clk or negedge ClrN) begin
    if (ClrN == 1'b0)
        acc <= 3'b000;
    else if (Ad == 1'b1)
        acc <= acc + Y;
end
endmodule
