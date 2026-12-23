module qsch_09_io_display_bcd_counter_7seg_7490_bcd2seg (
    input  wire SW,
    output wire [6:0] HEX,
    output reg  [3:0] Q
);
    reg [24:0] divider;
    wire clk_1hz;
    always @(posedge SW) begin
        if (divider == 25'd24999999) begin divider <= 25'd0; end
        else divider <= divider + 25'd1;
    end
    assign clk_1hz = (divider == 25'd24999999);
    always @(posedge clk_1hz) begin
        if (Q == 4'd9) Q <= 4'd0;
        else Q <= Q + 4'd1;
    end

    assign HEX = (Q == 4'd0) ? 7'b1000000 :
                 (Q == 4'd1) ? 7'b1111001 :
                 (Q == 4'd2) ? 7'b0100100 :
                 (Q == 4'd3) ? 7'b0110000 :
                 (Q == 4'd4) ? 7'b0011001 :
                 (Q == 4'd5) ? 7'b0010010 :
                 (Q == 4'd6) ? 7'b0000010 :
                 (Q == 4'd7) ? 7'b1111000 :
                 (Q == 4'd8) ? 7'b0000000 :
                 (Q == 4'd9) ? 7'b0010000 : 7'b1111111;
endmodule
