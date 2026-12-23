// Verilog-2001 equivalent of the 74194 register schematic.
module qsch_05_shiftregister_shiftreg_universal_74194_register_74194(
    input  SLSI,
    input  SRSI,
    input  [3:0] In,
    input  S0,
    input  S1,
    input  ClrN,
    input  Clk,
    output QA,
    output QB,
    output QC,
    output QD
);
    reg [3:0] state;

    assign QA = state[0];
    assign QB = state[1];
    assign QC = state[2];
    assign QD = state[3];

    always @(posedge Clk or negedge ClrN) begin
        if (!ClrN)
            state <= 4'b0000;
        else begin
            case ({S1, S0})
                2'b00: state <= state;
                2'b01: state <= {state[2:0], SRSI};
                2'b10: state <= {SLSI, state[3:1]};
                2'b11: state <= In;
                default: state <= state;
            endcase
        end
    end
endmodule
