// Generated Verilog-2001 equivalent of 14_Etc/07_Counter/4digits using 7447/4digitsSeg.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_07_Counter_4digits_using_7447_4digitsSeg_bdf_7d1f6e62 (
    input [0:0] KEY,
    input [0:0] SW,
    output [6:0] HEX,
    output [6:0] HEX1,
    output [6:0] HEX2,
    output [3:0] Ctr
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
reg [3:0] cnt0,cnt1,cnt2;
assign Ctr=cnt0;
assign HEX=seg7447(cnt0);assign HEX1=seg7447(cnt1);assign HEX2=seg7447(cnt2);
always @(posedge SW[0] or negedge KEY[0]) begin
    if(KEY[0]==1'b0)begin cnt0<=0;cnt1<=0;cnt2<=0;end
    else if(cnt0==9)begin cnt0<=0;if(cnt1==9)begin cnt1<=0;if(cnt2==9)cnt2<=0;else cnt2<=cnt2+1'b1;end else cnt1<=cnt1+1'b1;end
    else cnt0<=cnt0+1'b1;
end
endmodule
