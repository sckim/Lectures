module qsch_09_io_display_clock_divider_50mhz_clock (
    input  wire CLK50MHz,
    input  wire Enable,
    output reg  clk_1hz
);
    reg [24:0] count;
    always @(posedge CLK50MHz) begin
        if (!Enable) begin
            count <= 25'd0;
            clk_1hz <= 1'b0;
        end else if (count == 25'd24999999) begin
            count <= 25'd0;
            clk_1hz <= ~clk_1hz;
        end else begin
            count <= count + 25'd1;
        end
    end
endmodule
