// Verilog-2001 equivalent of the 3-bit TFF down-counter.
module qsch_07_counter_sync_counter_3bit_tff_down_tffu2(
    input  ClrN,
    input  Clock,
    output Tc,
    output Tb,
    output Ta
);
    reg [2:0] state;

    assign {Tc, Tb, Ta} = state;

    always @(posedge Clock or negedge ClrN) begin
        if (!ClrN)
            state <= 3'b000;
        else begin
            state[0] <= ~state[0];
            if (!state[0]) state[1] <= ~state[1];
            if (!state[1] && !state[0]) state[2] <= ~state[2];
        end
    end
endmodule
