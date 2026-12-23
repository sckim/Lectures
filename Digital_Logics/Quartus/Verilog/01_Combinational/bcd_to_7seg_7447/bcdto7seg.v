module qsch_01_combinational_bcd_to_7seg_7447_bcdto7seg (
    input wire [3:0] SW,
    output wire [6:0] HEX
);
    wire [6:0] segments_abcdefg;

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

    assign segments_abcdefg = decode_7447(SW);
    assign HEX = {segments_abcdefg[0], segments_abcdefg[1],
                  segments_abcdefg[2], segments_abcdefg[3],
                  segments_abcdefg[4], segments_abcdefg[5],
                  segments_abcdefg[6]};
endmodule
