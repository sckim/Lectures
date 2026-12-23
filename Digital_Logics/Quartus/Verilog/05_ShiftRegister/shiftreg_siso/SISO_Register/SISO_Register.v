// Verilog-2001 equivalent of the 4-bit SISO shift register.
module qsch_05_shiftregister_shiftreg_siso_siso_register_siso_register(
    input  SI,
    input  Shift,
    input  Clock,
    input  ClrN,
    output Q3,
    output Q2,
    output Q1,
    output Q0
);
    reg [3:0] state;

    assign {Q3, Q2, Q1, Q0} = state;

    always @(posedge Clock or negedge ClrN) begin
        if (!ClrN)
            state <= 4'b0000;
        else if (Shift)
            state <= {SI, state[3:1]};
    end
endmodule
