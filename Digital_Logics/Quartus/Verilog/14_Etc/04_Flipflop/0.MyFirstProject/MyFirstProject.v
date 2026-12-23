// Generated Verilog-2001 equivalent of 14_Etc/04_Flipflop/0.MyFirstProject/MyFirstProject.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_04_Flipflop_0_MyFirstProject_MyFirstProject_bdf_84c736ba (
    input DIn,
    input ClkIn,
    input PreN,
    input ClrN,
    output QOut
);
reg q_state;
assign QOut = q_state;
always @(posedge ClkIn or negedge PreN or negedge ClrN) begin
    if (ClrN == 1'b0)
        q_state <= 1'b0;
    else if (PreN == 1'b0)
        q_state <= 1'b1;
    else
        q_state <= DIn;
end
endmodule
