module qsch_04_flipflop_debouncing_circuit_debounce_circuit_debouce (
    input wire S_n,
    input wire R_n,
    output wire Q,
    output wire Q_n
);
    reg state;

    assign Q = state;
    assign Q_n = ~state;

    always @* begin
        case ({S_n, R_n})
            2'b01: state = 1'b1;
            2'b10: state = 1'b0;
            2'b11: state = state;
            default: state = 1'bx;
        endcase
    end
endmodule
