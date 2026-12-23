// Verilog-2001 equivalent of the 74195 shift/parallel-load schematic.
module qsch_05_shiftregister_shiftreg_pipo_74195_pipo(
    input  ClrN,
    input  KN,
    input  LDN,
    input  Clk,
    input  J,
    input  [3:0] D,
    output [3:0] Q
);
    reg [3:0] state;

    assign Q = state;

    always @(posedge Clk or negedge ClrN) begin
        if (!ClrN)
            state <= 4'b0000;
        else if (!LDN)
            state <= D;
        else
            state <= {state[2:0], J};
    end
endmodule
