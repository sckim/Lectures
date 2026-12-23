// Verilog-2001 equivalent of the 3-bit upward ripple counter.
module qsch_06_ripplecounter_ripple_counter_3bit_up_down_3bit_ripple(
    input  n_cp,
    input  ClrN,
    output [2:0] Q
);
    reg [2:0] state;
    wire q0_n = ~state[0];

    assign Q = state;

    always @(negedge n_cp or negedge ClrN) begin
        if (!ClrN) state[0] <= 1'b0;
        else       state[0] <= ~state[0];
    end
    always @(negedge state[0] or negedge ClrN) begin
        if (!ClrN) state[1] <= 1'b0;
        else       state[1] <= ~state[1];
    end
    always @(negedge state[1] or negedge ClrN) begin
        if (!ClrN) state[2] <= 1'b0;
        else       state[2] <= ~state[2];
    end
endmodule
