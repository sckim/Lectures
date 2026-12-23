module qsch_04_flipflop_ff_gate_level_d_jk_t_d_flipflop (
    input wire Clk,
    input wire D,
    output wire Q,
    output wire Q_not
);
    reg state;

    assign Q = state;
    assign Q_not = ~state;

    always @* begin
        if (Clk)
            state = D;
    end
endmodule
