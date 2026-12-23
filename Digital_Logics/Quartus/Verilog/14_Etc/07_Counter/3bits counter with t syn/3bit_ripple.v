// Generated Verilog-2001 equivalent of 14_Etc/07_Counter/3bits counter with t syn/3bit_ripple.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_07_Counter_3bits_counter_with_t_syn_3bit_ripple_bdf_aaf175fd (
    input n_clk,
    input n_reset,
    output Q0,
    output Q1,
    output Q2
);
reg [2:0] count;
assign Q0=count[0]; assign Q1=count[1]; assign Q2=count[2];
always @(negedge n_clk or negedge n_reset) begin
    if (n_reset == 1'b0) count[0] <= 1'b0;
    else count[0] <= ~count[0];
end
always @(negedge count[0] or negedge n_reset) begin
    if (n_reset == 1'b0) count[1] <= 1'b0;
    else count[1] <= ~count[1];
end
always @(negedge count[1] or negedge n_reset) begin
    if (n_reset == 1'b0) count[2] <= 1'b0;
    else count[2] <= ~count[2];
end
endmodule
