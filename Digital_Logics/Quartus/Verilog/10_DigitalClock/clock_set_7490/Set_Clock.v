module qsch_10_digitalclock_clock_set_7490_set_clock (
    input  wire Clock_50,
    input  wire [2:0] SW,
    output wire [6:0] HEX0,
    output wire [6:0] HEX1,
    output wire [6:0] HEX2,
    output wire [6:0] HEX3,
    output wire [6:0] HEX4,
    output wire [6:0] HEX5
);
    reg [25:0] divider;
    reg [3:0] s0,s1,m0,m1,h0,h1;
    wire tick=(divider==26'd49999999);
    always @(posedge Clock_50) begin
        if (divider==26'd49999999) divider<=0; else divider<=divider+1;
    end
    always @(posedge Clock_50) begin
        if (SW != 3'b000) begin
            if (SW[0]) begin if(s0==9) s0<=0; else s0<=s0+1; end
            if (SW[1]) begin if(s1==5) s1<=0; else s1<=s1+1; end
            if (SW[2]) begin if({h1,h0}==8'h23) begin h1<=0;h0<=0; end
                              else if(h0==9) begin h0<=0;h1<=h1+1; end else h0<=h0+1; end
        end else if (tick) begin
            if(s0==9) begin s0<=0;
                if(s1==5) begin s1<=0;
                    if(m0==9) begin m0<=0;
                        if(m1==5) begin m1<=0;
                            if({h1,h0}==8'h23) begin h1<=0;h0<=0; end
                            else if(h0==9) begin h0<=0;h1<=h1+1; end else h0<=h0+1;
                        end else m1<=m1+1; end
                    else m0<=m0+1; end
                else s1<=s1+1; end
            else s0<=s0+1;
        end
    end
    function [6:0] seg; input [3:0] d;
    case(d)
      0:seg=7'b1000000;1:seg=7'b1111001;2:seg=7'b0100100;3:seg=7'b0110000;
      4:seg=7'b0011001;5:seg=7'b0010010;6:seg=7'b0000010;7:seg=7'b1111000;
      8:seg=7'b0000000;9:seg=7'b0010000;default:seg=7'b1111111;
    endcase endfunction
    assign HEX0=seg(s0);assign HEX1=seg(s1);assign HEX2=seg(m0);
    assign HEX3=seg(m1);assign HEX4=seg(h0);assign HEX5=seg(h1);
endmodule
