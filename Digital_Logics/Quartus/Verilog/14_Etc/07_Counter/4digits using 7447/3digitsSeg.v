// Generated Verilog-2001 equivalent of 14_Etc/07_Counter/4digits using 7447/3digitsSeg.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_07_Counter_4digits_using_7447_3digitsSeg_bdf_1f46258d (
    input [0:0] KEY,
    input [0:0] SW,
    output [6:0] HEX,
    output [6:0] HEX1,
    output [6:0] HEX2,
    output [3:0] Ctr,
    output [6:0] HEX3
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
reg [25:0] clock_div;
reg clk1;
reg [3:0] cnt0,cnt1,cnt2,cnt3;
assign Ctr=cnt0;
assign HEX=seg7447(cnt0); assign HEX1=seg7447(cnt1); assign HEX2=seg7447(cnt2); assign HEX3=seg7447(cnt3);
always @(posedge SW[0] or negedge KEY[0]) begin
    if (KEY[0]==1'b0) begin clock_div<=0;clk1<=0;cnt0<=0;cnt1<=0;cnt2<=0;cnt3<=0;end
    else if(clock_div==26'd49999999) begin clock_div<=0;clk1<=~clk1;end
    else clock_div<=clock_div+1'b1;
end
always @(posedge clk1 or negedge KEY[0]) begin
    if(KEY[0]==1'b0)cnt0<=0; else if(cnt0==9)cnt0<=0;else cnt0<=cnt0+1'b1;
end
always @(posedge cnt0[3] or negedge KEY[0]) begin
    if(KEY[0]==1'b0)cnt1<=0; else if(cnt1==9)cnt1<=0;else cnt1<=cnt1+1'b1;
end
always @(posedge cnt1[3] or negedge KEY[0]) begin
    if(KEY[0]==1'b0)cnt2<=0; else if(cnt2==9)cnt2<=0;else cnt2<=cnt2+1'b1;
end
always @(posedge cnt2[3] or negedge KEY[0]) begin
    if(KEY[0]==1'b0)cnt3<=0; else if(cnt3==9)cnt3<=0;else cnt3<=cnt3+1'b1;
end
endmodule
