// Verilog-2001 equivalent of the 3-bit Johnson counter.
module qsch_07_counter_johnson_counter_3bit_johnscounter(
    input  Clk,
    input  ClrN,
    output Q2,
    output Q1,
    output Q0
);
    reg [2:0] state;

    assign {Q2, Q1, Q0} = state;

    always @(posedge Clk or negedge ClrN) begin
        if (!ClrN)
            state <= 3'b000;
        else
            state <= {~state[0], state[2], state[1]};
    end
endmodule
