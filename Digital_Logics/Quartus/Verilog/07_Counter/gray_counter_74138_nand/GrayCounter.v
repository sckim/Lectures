// Verilog-2001 equivalent of the NAND Gray counter.
module qsch_07_counter_gray_counter_74138_nand_graycounter(
    input  CLK,
    output Q2,
    output Q1,
    output Q0
);
    reg [24:0] divider;
    reg [2:0] state;
    wire divided_clock = divider[24];
    wire [2:0] gray = state ^ (state >> 1);

    assign {Q2, Q1, Q0} = gray;

    always @(posedge CLK)
        divider <= divider + 25'd1;

    always @(posedge divided_clock) begin
        if (state == 3'd7)
            state <= 3'd0;
        else
            state <= state + 3'd1;
    end
endmodule
