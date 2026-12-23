module qsch_04_flipflop_sr_latch_sr_latch (
    input wire S,
    input wire R,
    output wire Q,
    output wire notQ
);
    reg state;

    assign Q = state;
    assign notQ = ~state;

    always @* begin
        case ({S, R})
            2'b10: state = 1'b1;
            2'b01: state = 1'b0;
            2'b00: state = state;
            default: state = 1'bx;
        endcase
    end
endmodule
