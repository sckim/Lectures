// cpu_alu.v: Combinational ALU (Arithmetic Logic Unit)
// Operation selected by alu_op: 0=PASS B, 1=ADD, 2=SUB, 3=AND, 4=OR
module cpu_alu (
    input      [7:0] a,        // Accumulator (ACC) value
    input      [7:0] b,        // RAM read value or immediate value
    input      [2:0] alu_op,
    output reg [7:0] y,
    output           zero      // y == 0
);
    always @(*) begin
        case (alu_op)
            3'd0:    y = b;
            3'd1:    y = a + b;
            3'd2:    y = a - b;
            3'd3:    y = a & b;
            3'd4:    y = a | b;
            default: y = 8'h00;
        endcase
    end
    assign zero = (y == 8'h00);
endmodule
