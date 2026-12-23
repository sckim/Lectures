// Block interface inferred from neighboring SEVSEG VHDL entity.
module qsch_11_vhdl_seg7_decoder_sevseg (
    input  wire [9:0] SW,
    output wire [6:0] HEX0,
    output wire [6:0] HEX1,
    output wire [6:0] HEX2,
    output wire [6:0] HEX3,
    input  wire [3:0] KEY,
    input  wire CLOCK_50
);
    integer prescaler;
    reg [13:0] number;
    integer seg1,seg2,seg3,seg4;

    always @(posedge CLOCK_50) begin
        if (prescaler < 100000*SW) prescaler <= prescaler + 1;
        else begin
            prescaler <= 0;
            if (prescaler == 0) begin
                if (KEY[0]) begin if(number<9999) number<=number+1; else number<=0; end
                else begin if(number>0) number<=number-1; else number<=9999; end
            end
        end
    end

    always @* begin
        seg1=number%10;
        seg2=(number/10)%10;
        seg3=(number/100)%10;
        seg4=(number/1000)%10;
    end

    function [6:0] int_to7seg; input [3:0] d;
    case(d)
      0:int_to7seg=7'b1000000;1:int_to7seg=7'b1111001;2:int_to7seg=7'b0100100;
      3:int_to7seg=7'b0110000;4:int_to7seg=7'b0011001;5:int_to7seg=7'b0010010;
      6:int_to7seg=7'b0000010;7:int_to7seg=7'b1111000;8:int_to7seg=7'b0000000;
      9:int_to7seg=7'b0010000;default:int_to7seg=7'b1111111;
    endcase endfunction
    assign HEX0=int_to7seg(seg1[3:0]);
    assign HEX1=int_to7seg(seg2[3:0]);
    assign HEX2=int_to7seg(seg3[3:0]);
    assign HEX3=int_to7seg(seg4[3:0]);
endmodule
