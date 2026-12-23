module qsch_11_vhdl_clock_blocks_vhdl_digitalclock (
    input  wire CLOCK_50MHz,
    input  wire ResetN,
    output wire LED0
);
    reg [24:0] count;
    reg clk_1hz;
    reg [3:0] decade;

    always @(posedge CLOCK_50MHz or negedge ResetN) begin
        if (!ResetN) begin count <= 25'd0; clk_1hz <= 1'b0; end
        else if (count == 25'd24999999) begin count <= 25'd0; clk_1hz <= ~clk_1hz; end
        else count <= count + 25'd1;
    end

    always @(posedge clk_1hz or negedge ResetN) begin
        if (!ResetN) decade <= 4'd0;
        else if (decade == 4'd9) decade <= 4'd0;
        else decade <= decade + 4'd1;
    end

    assign LED0 = (decade == 4'd9);
endmodule
