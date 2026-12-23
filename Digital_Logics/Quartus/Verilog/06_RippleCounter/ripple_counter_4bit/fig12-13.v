// Verilog-2001 equivalent of the 4-bit ripple counter with reset.
module qsch_06_ripplecounter_ripple_counter_4bit_fig12_13(
    input  rd_n,
    input  cp0_n,
    output L0,
    output L3,
    output L2,
    output L1
);
    reg [3:0] state;

    assign {L3, L2, L1, L0} = state;

    always @(negedge cp0_n or negedge rd_n) begin
        if (!rd_n) state[0] <= 1'b0;
        else       state[0] <= ~state[0];
    end
    always @(negedge state[0] or negedge rd_n) begin
        if (!rd_n) state[1] <= 1'b0;
        else       state[1] <= ~state[1];
    end
    always @(negedge state[1] or negedge rd_n) begin
        if (!rd_n) state[2] <= 1'b0;
        else       state[2] <= ~state[2];
    end
    always @(negedge state[2] or negedge rd_n) begin
        if (!rd_n) state[3] <= 1'b0;
        else       state[3] <= ~state[3];
    end
endmodule
