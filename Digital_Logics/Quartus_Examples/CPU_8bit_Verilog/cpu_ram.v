// cpu_ram.v: 16 x 8 data RAM (asynchronous read, synchronous write)
module cpu_ram (
    input            clk,
    input            we,
    input      [3:0] addr,
    input      [7:0] wdata,
    output     [7:0] rdata
);
    reg [7:0] mem [0:15];
	 
    integer k;
    initial for (k = 0; k < 16; k = k + 1) mem[k] = 8'h00;
	 
    always @(posedge clk) 
		if (we) 
			mem[addr] <= wdata;
    
	 assign rdata = mem[addr];
endmodule
