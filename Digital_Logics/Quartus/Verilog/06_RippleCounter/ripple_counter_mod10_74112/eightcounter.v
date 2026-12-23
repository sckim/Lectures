// Verilog-2001 equivalent of the 50 MHz clock-divided modulo-10 counter.
module qsch_06_ripplecounter_ripple_counter_mod10_74112_eightcounter(
    input  CP_50MHz,
    output Qa_LSB,
    output Qb,
    output Qc,
    output Qd_MSB
);
    reg [24:0] divider;
    reg divided_clock;
    reg [3:0] state;
    assign {Qd_MSB, Qc, Qb, Qa_LSB} = state;

    always @(posedge CP_50MHz) begin
        if (divider == 25'd24_999_999) begin
            divider <= 25'd0;
            divided_clock <= ~divided_clock;
        end
        else
            divider <= divider + 25'd1;
    end

    always @(posedge divided_clock) begin
        if (state == 4'd9)
            state <= 4'd0;
        else
            state <= state + 4'd1;
    end
endmodule
