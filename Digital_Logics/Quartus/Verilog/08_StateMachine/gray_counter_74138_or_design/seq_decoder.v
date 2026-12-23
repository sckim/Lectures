module qsch_08_statemachine_gray_counter_74138_or_design_seq_decoder (
    input  wire clk,
    output reg  [2:0] q
);
    reg [2:0] binary;
    always @(posedge clk) begin
        if (binary == 3'd7) binary <= 3'd0;
        else binary <= binary + 3'd1;
    end
    always @* begin
        q = (binary >> 1) ^ binary;
    end
endmodule
