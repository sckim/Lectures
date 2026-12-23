`timescale 1ns/1ps
// tb_cpu_core.v: Runs the program that sums 1 through 10 and checks the result (55).
module tb_cpu_core;
    reg clk = 0, rst = 1;
    wire [7:0] out_reg, ir, acc;
    wire [3:0] pc;
    wire [1:0] state;
    wire       halted, z;
    integer    cycles = 0;
    reg        started = 0;

    cpu_core dut (.clk(clk), .rst(rst), .out_reg_o(out_reg), .halted(halted),
                  .pc_o(pc), .ir_o(ir), .acc_o(acc), .z_o(z), .state_o(state));

    always #10 clk = ~clk;   // 50 MHz

    // Print the status after each instruction completes (when entering the next FETCH).
    always @(posedge clk) if (!rst) begin
        cycles <= cycles + 1;
        if (state == 2'd0 && started)
            $display("t=%0t  last IR=%h  ACC=%h(%0d)  Z=%b  next PC=%h", $time, ir, acc, acc, z, pc);
        if (state == 2'd0) started <= 1;
    end

    initial begin
        $dumpfile("tb_cpu_core.vcd");
        $dumpvars(0, tb_cpu_core);
        #45 rst = 0;
        wait (halted || cycles > 2000);
        #40;
        $display("----");
        $display("cycles=%0d  OUT=%0d (0x%h)  halted=%b", cycles, out_reg, out_reg, halted);
        if (halted && out_reg == 8'd55) $display("PASS: 1+2+...+10 = 55");
        else                            $display("FAIL");
        $finish;
    end
endmodule
