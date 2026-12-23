// Verilog-2001 equivalent of the two-digit 7490/7447 counter schematic.
module qsch_07_counter_bcd_counter_2digit_7490_7447_2digitsseg(
    input  KEY0,
    input  SW0,
    output HEX0,
    output HEX1,
    output HEX2,
    output HEX3,
    output HEX4,
    output HEX5,
    output HEX6,
    output HEX10,
    output HEX11,
    output HEX12,
    output HEX13,
    output HEX14,
    output HEX15,
    output HEX16,
    output A,
    output B,
    output C,
    output D
);
    reg [3:0] tens;
    reg [3:0] ones;
    reg [6:0] seg0;
    reg [6:0] seg1;

    assign A = ones[0];
    assign B = ones[1];
    assign C = ones[2];
    assign D = ones[3];
    assign {HEX6, HEX5, HEX4, HEX3, HEX2, HEX1, HEX0} = ~seg0;
    assign {HEX16, HEX15, HEX14, HEX13, HEX12, HEX11, HEX10} = ~seg1;

    always @(posedge KEY0 or negedge KEY0) begin
        if (!KEY0) begin
            tens <= 4'd0;
            ones <= 4'd0;
        end
        else if (SW0) begin
            tens <= 4'd9;
            ones <= 4'd9;
        end
        else if (ones == 4'd9) begin
            ones <= 4'd0;
            if (tens == 4'd9) tens <= 4'd0;
            else tens <= tens + 4'd1;
        end
        else
            ones <= ones + 4'd1;
    end

    always @* begin
        case (ones)
            4'd0: seg0 = 7'b1111110;
            4'd1: seg0 = 7'b0110000;
            4'd2: seg0 = 7'b1101101;
            4'd3: seg0 = 7'b1111001;
            4'd4: seg0 = 7'b0110011;
            4'd5: seg0 = 7'b1011011;
            4'd6: seg0 = 7'b1011111;
            4'd7: seg0 = 7'b1110000;
            4'd8: seg0 = 7'b1111111;
            4'd9: seg0 = 7'b1111011;
            default: seg0 = 7'b0000000;
        endcase
        case (tens)
            4'd0: seg1 = 7'b1111110;
            4'd1: seg1 = 7'b0110000;
            4'd2: seg1 = 7'b1101101;
            4'd3: seg1 = 7'b1111001;
            4'd4: seg1 = 7'b0110011;
            4'd5: seg1 = 7'b1011011;
            4'd6: seg1 = 7'b1011111;
            4'd7: seg1 = 7'b1110000;
            4'd8: seg1 = 7'b1111111;
            4'd9: seg1 = 7'b1111011;
            default: seg1 = 7'b0000000;
        endcase
    end
endmodule
