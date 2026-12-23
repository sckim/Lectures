module qsch_11_vhdl_seg7_de1soc_sevensegments_tb (
    input  wire [3:0] bcd,
    output reg  [6:0] Display
);
    always @* begin
        case (bcd)
            4'd0: Display=7'b0000001;
            4'd1: Display=7'b1001111;
            4'd2: Display=7'b0010010;
            4'd3: Display=7'b0110000;
            4'd4: Display=7'b1001100;
            4'd5: Display=7'b0100100;
            4'd6: Display=7'b1100000;
            4'd7: Display=7'b0001111;
            4'd8: Display=7'b0000000;
            4'd9: Display=7'b0011000;
            default: Display=7'b1111111;
        endcase
    end
endmodule
