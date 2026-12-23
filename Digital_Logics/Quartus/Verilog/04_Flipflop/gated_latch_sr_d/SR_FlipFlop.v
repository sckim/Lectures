module qsch_04_flipflop_gated_latch_sr_d_sr_flipflop (
    input wire CP,
    input wire S,
    input wire R,
    output wire Q,
    output wire Q_n
);
    reg state;

    assign Q = state;
    assign Q_n = ~state;

    always @* begin
        if (CP) begin
            case ({S, R})
                2'b10: state = 1'b1;
                2'b01: state = 1'b0;
                2'b00: state = state;
                default: state = 1'bx;
            endcase
        end
    end
endmodule
