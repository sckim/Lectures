// Verilog-2001 equivalent of the modulo-6 ripple counter with NOR reset.
module qsch_06_ripplecounter_ripple_counter_3bit_nor_reset_fig12_9(
    input  cp0_n,
    output [2:0] Z
);
    reg [2:0] state;
    wire reset_n = ~((state[2] == 1'b1) && (state[1] == 1'b1));

    assign Z = state;

    always @(negedge cp0_n or negedge reset_n) begin
        if (!reset_n) state[0] <= 1'b0;
        else          state[0] <= ~state[0];
    end
    always @(negedge state[0] or negedge reset_n) begin
        if (!reset_n) state[1] <= 1'b0;
        else          state[1] <= ~state[1];
    end
    always @(negedge state[1] or negedge reset_n) begin
        if (!reset_n) state[2] <= 1'b0;
        else          state[2] <= ~state[2];
    end
endmodule
