// Generated Verilog-2001 equivalent of 14_Etc/07_Counter/Ten_Counter/TenCnt.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_07_Counter_Ten_Counter_TenCnt_bdf_8c8032f7 (
    input KEY,
    input CLK,
    output tenSec,
    output [3:0] Q,
    output [7:0] DISP,
    output [6:0] HEX,
    output [6:0] HEX1
);
function [6:0] seg7447;
    input [3:0] bcd;
    begin
        case (bcd)
            4'h0: seg7447 = 7'b1000000;
            4'h1: seg7447 = 7'b1111001;
            4'h2: seg7447 = 7'b0100100;
            4'h3: seg7447 = 7'b0110000;
            4'h4: seg7447 = 7'b0011001;
            4'h5: seg7447 = 7'b0010010;
            4'h6: seg7447 = 7'b0000010;
            4'h7: seg7447 = 7'b1111000;
            4'h8: seg7447 = 7'b0000000;
            4'h9: seg7447 = 7'b0010000;
            default: seg7447 = 7'b1111111;
        endcase
    end
endfunction
reg [24:0] div_count;
reg clk1;
reg [3:0] ones;
reg [3:0] tens;
assign Q=ones;
assign tenSec=((tens==4'd9)&&(ones==4'd9));
assign DISP={1'b0, seg7447(ones)};
assign HEX=seg7447(ones);assign HEX1=seg7447(tens);
always @(posedge CLK) begin
    if(KEY==1'b1) begin
        if(div_count==25'd24999999) begin div_count<=0;clk1<=~clk1;end
        else div_count<=div_count+1'b1;
    end
end
always @(posedge clk1) begin
    if(ones==9)begin ones<=0;if(tens==9)tens<=0;else tens<=tens+1'b1;end
    else ones<=ones+1'b1;
end
endmodule
