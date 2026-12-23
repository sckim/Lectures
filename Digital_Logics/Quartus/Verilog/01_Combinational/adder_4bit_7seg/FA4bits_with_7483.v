module qsch_01_combinational_adder_4bit_7seg_fa4bits_with_7483 (
    input wire [3:0] A,
    input wire [3:0] B,
    output wire [7:0] LEDR,
    output wire [6:0] HEX0,
    output wire [6:0] HEX1,
    output wire [6:0] HEX4,
    output wire [6:0] HEX5,
    output wire [4:0] S
);
    wire [4:0] binary_sum;
    wire correction;
    wire [4:0] corrected_sum;
    wire [6:0] digit_a;
    wire [6:0] digit_b;
    wire [6:0] digit_corrected;
    wire [6:0] digit_correction;

    function [6:0] decode_7447;
        input [3:0] value;
        begin
            case (value)
                4'd0: decode_7447 = 7'b0000001;
                4'd1: decode_7447 = 7'b1001111;
                4'd2: decode_7447 = 7'b0010010;
                4'd3: decode_7447 = 7'b0000110;
                4'd4: decode_7447 = 7'b1001100;
                4'd5: decode_7447 = 7'b0100100;
                4'd6: decode_7447 = 7'b0100000;
                4'd7: decode_7447 = 7'b0001111;
                4'd8: decode_7447 = 7'b0000000;
                4'd9: decode_7447 = 7'b0000100;
                default: decode_7447 = 7'bxxxxxxx;
            endcase
        end
    endfunction

    assign LEDR = {B, A};
    assign binary_sum = {1'b0, A} + {1'b0, B};
    assign correction = binary_sum[4] |
                        (binary_sum[3] & (binary_sum[2] | binary_sum[1]));
    assign corrected_sum = {1'b0, binary_sum[3:0]} +
                           (correction ? 5'd6 : 5'd0);
    assign S = corrected_sum;

    assign digit_a = decode_7447(A);
    assign digit_b = decode_7447(B);
    assign digit_corrected = decode_7447(corrected_sum[3:0]);
    assign digit_correction = decode_7447({3'b000, correction});
    assign HEX0 = {digit_a[0], digit_a[1], digit_a[2], digit_a[3],
                   digit_a[4], digit_a[5], digit_a[6]};
    assign HEX1 = {digit_b[0], digit_b[1], digit_b[2], digit_b[3],
                   digit_b[4], digit_b[5], digit_b[6]};
    assign HEX4 = {digit_corrected[0], digit_corrected[1],
                   digit_corrected[2], digit_corrected[3],
                   digit_corrected[4], digit_corrected[5],
                   digit_corrected[6]};
    assign HEX5 = {digit_correction[0], digit_correction[1],
                   digit_correction[2], digit_correction[3],
                   digit_correction[4], digit_correction[5],
                   digit_correction[6]};
endmodule
