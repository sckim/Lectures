// Verilog-2001 equivalent of the 74165 8-bit PISO shift register.
module qsch_05_shiftregister_shiftreg_piso_74165_piso(
    input  Clk,
    input  SI,
    input  A,
    input  B,
    input  C,
    input  D,
    input  E,
    input  F,
    input  G,
    input  H,
    input  Shift_load,
    input  Clk_Inhibit,
    output QH,
    output QHn
);
    reg [7:0] state;

    assign QH  = state[7];
    assign QHn = ~state[7];

    always @(posedge Clk) begin
        if (!Shift_load)
            state <= {H, G, F, E, D, C, B, A};
        else if (!Clk_Inhibit)
            state <= {state[6:0], SI};
    end
endmodule
