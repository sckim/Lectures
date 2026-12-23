module qsch_04_flipflop_ff_gate_level_d_jk_t_t_flipflop (
    input wire T,
    input wire Clk,
    output wire Q,
    output wire Q_not
);
    reg state;

    assign Q = state;
    assign Q_not = ~state;

    always @* begin
        if (Clk && T)
            state = 1'bx;
    end
endmodule
