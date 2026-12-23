// Generated Verilog-2001 equivalent of 14_Etc/07_Counter/3bits counter with t syn/3bit_counter.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_07_Counter_3bits_counter_with_t_syn_3bit_counter_bdf_7d76ad2e (
    input n_clk,
    input n_reset,
    output Q0,
    output Q1,
    output Q2
);
reg [2:0] count;
assign Q0=count[0]; assign Q1=count[1]; assign Q2=count[2];
always @(negedge n_clk or negedge n_reset) begin
    if (n_reset == 1'b0) count <= 3'b000;
    else begin
        count[0] <= ~count[0];
        if (count[0] == 1'b1) count[1] <= ~count[1];
        if (count[1:0] == 2'b11) count[2] <= ~count[2];
    end
end
endmodule
