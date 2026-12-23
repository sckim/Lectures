module qsch_04_flipflop_gated_latch_sr_d_d_flipflop (
    input wire D,
    input wire Clk,
    output wire Q,
    output wire Q_n
);
    reg state;

    assign Q = state;
    assign Q_n = ~state;

    always @* begin
        if (Clk)
            state = D;
    end
endmodule
