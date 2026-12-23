// Verilog-2001 equivalent of the OR-based Gray counter.
module qsch_07_counter_gray_counter_74138_or_graycode(
    input  CLK,
    output Q2,
    output Q1,
    output Q0
);
    reg [2:0] state;
    wire [2:0] gray = state ^ (state >> 1);

    assign {Q2, Q1, Q0} = gray;

    always @(posedge CLK) begin
        if (state == 3'd7)
            state <= 3'd0;
        else
            state <= state + 3'd1;
    end
endmodule
