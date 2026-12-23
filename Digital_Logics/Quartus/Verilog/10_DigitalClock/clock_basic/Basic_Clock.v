module qsch_10_digitalclock_clock_basic_basic_clock (
    input  wire Clock_50,
    output wire [6:0] HEX0,
    output wire [6:0] HEX1,
    output wire [6:0] HEX2,
    output wire [6:0] HEX3,
    output wire [6:0] HEX4,
    output wire [6:0] HEX5
);
    reg [25:0] divider;
    reg [3:0] s0, s1, m0, m1, h0, h1;
    wire tick = (divider == 26'd49999999);

    always @(posedge Clock_50) begin
        if (divider == 26'd49999999) divider <= 26'd0;
        else divider <= divider + 26'd1;
    end
    always @(posedge Clock_50) begin
        if (tick) begin
            if (s0 == 4'd9) begin s0 <= 0;
                if (s1 == 4'd5) begin s1 <= 0;
                    if (m0 == 4'd9) begin m0 <= 0;
                        if (m1 == 4'd5) begin m1 <= 0;
                            if ({h1,h0} == 8'h23) begin h1 <= 0; h0 <= 0; end
                            else if (h0 == 4'd9) begin h0 <= 0; h1 <= h1 + 1'b1; end
                            else h0 <= h0 + 1'b1;
                        end else m1 <= m1 + 1'b1;
                    end else m0 <= m0 + 1'b1;
                end else s1 <= s1 + 1'b1;
            end else s0 <= s0 + 1'b1;
        end
    end

    function [6:0] seg; input [3:0] d;
    case (d)
        4'd0: seg=7'b1000000; 4'd1: seg=7'b1111001; 4'd2: seg=7'b0100100;
        4'd3: seg=7'b0110000; 4'd4: seg=7'b0011001; 4'd5: seg=7'b0010010;
        4'd6: seg=7'b0000010; 4'd7: seg=7'b1111000; 4'd8: seg=7'b0000000;
        4'd9: seg=7'b0010000; default: seg=7'b1111111;
    endcase
    endfunction
    
    assign HEX0=seg(s0); assign HEX1=seg(s1); assign HEX2=seg(m0);
    assign HEX3=seg(m1); assign HEX4=seg(h0); assign HEX5=seg(h1);
endmodule
