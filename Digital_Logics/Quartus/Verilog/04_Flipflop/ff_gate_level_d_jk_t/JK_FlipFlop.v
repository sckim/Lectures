module qsch_04_flipflop_ff_gate_level_d_jk_t_jk_flipflop (
    input wire J,
    input wire K,
    input wire CP,
    output wire Q,
    output wire Q_not
);
    reg state;

    assign Q = state;
    assign Q_not = ~state;

    always @* begin
        if (CP) begin
            case ({J, K})
                2'b00: state = state;
                2'b01: state = 1'b0;
                2'b10: state = 1'b1;
                default: state = 1'bx;
            endcase
        end
    end
endmodule
