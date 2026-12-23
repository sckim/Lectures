// Generated Verilog-2001 equivalent of 14_Etc/07_Counter/counter_de1soc_my_first_fpga/my_first_fpga_top.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_07_Counter_counter_de1soc_my_first_fpga_my_first_fpga_top_bdf_7fa90302 (
    input osc_clk,
    input [0:0] button,
    output [7:0] LED
);
reg pll_clock;
reg [3:0] pll_div;
reg [31:0] counter;
wire [7:0] low_slice;
wire [7:0] high_slice;
assign low_slice=counter[24:17];
assign high_slice=counter[26:19];
assign LED=(button[0]==1'b1)?high_slice:low_slice;
// PLL metadata specifies refclk 50 MHz and outclk0 5 MHz.
always @(posedge osc_clk) begin
    if(pll_div==4'd9) begin pll_div<=0;pll_clock<=~pll_clock;end
    else pll_div<=pll_div+1'b1;
end
always @(posedge pll_clock) counter<=counter+1'b1;
endmodule
