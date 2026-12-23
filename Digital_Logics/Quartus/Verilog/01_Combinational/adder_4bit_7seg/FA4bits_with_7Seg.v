module qsch_01_combinational_adder_4bit_7seg_fa4bits_with_7seg (
    input wire [3:0] A,
    input wire [3:0] B,
    output wire [4:0] S,
    output wire [7:0] LEDR,
    output wire [6:0] HEX0,
    output wire [6:0] HEX1,
    output wire [6:0] HEX4,
    output wire [6:0] HEX5
);
    wire [4:0] full_sum;
    wire [6:0] digit_a;
    wire [6:0] digit_b;
    wire [6:0] digit_sum;
    wire [6:0] digit_carry;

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

    assign full_sum = {1'b0, A} + {1'b0, B};
    assign S = full_sum;
    assign LEDR = {B, A};

    assign digit_a = decode_7447(A);
    assign digit_b = decode_7447(B);
    assign digit_sum = decode_7447(full_sum[3:0]);
    assign digit_carry = decode_7447({3'b000, full_sum[4]});
    assign HEX0 = {digit_a[0], digit_a[1], digit_a[2], digit_a[3],
                   digit_a[4], digit_a[5], digit_a[6]};
    assign HEX1 = {digit_b[0], digit_b[1], digit_b[2], digit_b[3],
                   digit_b[4], digit_b[5], digit_b[6]};
    assign HEX4 = {digit_sum[0], digit_sum[1], digit_sum[2], digit_sum[3],
                   digit_sum[4], digit_sum[5], digit_sum[6]};
    assign HEX5 = {digit_carry[0], digit_carry[1], digit_carry[2],
                   digit_carry[3], digit_carry[4], digit_carry[5],
                   digit_carry[6]};
endmodule
