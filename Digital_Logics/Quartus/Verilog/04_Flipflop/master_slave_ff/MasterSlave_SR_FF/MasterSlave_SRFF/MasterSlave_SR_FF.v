module qsch_04_flipflop_master_slave_ff_masterslave_sr_ff_masterslave_srff_masterslave_sr_ff (
    input wire Cp,
    input wire S,
    input wire R,
    output wire Q,
    output wire Q_Bar,
    output wire Y,
    output wire Y_Bar
);
    reg master_state;
    reg slave_state;

    assign Y = master_state;
    assign Y_Bar = ~master_state;
    assign Q = slave_state;
    assign Q_Bar = ~slave_state;

    always @* begin
        if (Cp) begin
            case ({S, R})
                2'b10: master_state = 1'b1;
                2'b01: master_state = 1'b0;
                2'b00: master_state = master_state;
                default: master_state = 1'bx;
            endcase
        end
    end

    always @* begin
        if (!Cp)
            slave_state = master_state;
    end
endmodule
