// Block wrapper interface inferred from UART VHDL and TX/RX neighbors.
module qsch_11_vhdl_uart_tx_rx_block1 (
    input  wire CLOCK_50,
    input  wire [9:0] SW,
    input  wire [3:0] KEY,
    input  wire UART_RXD,
    output reg  [9:0] LEDR,
    output reg  [7:0] LEDG,
    output wire UART_TXD
);
    reg [7:0] tx_data;
    reg tx_start;
    wire tx_busy;
    wire [7:0] rx_data;
    wire rx_busy;
    reg [7:0] rx_busy_prev;

    always @(posedge CLOCK_50) begin
        rx_busy_prev[0] <= rx_busy;
        if (!rx_busy && rx_busy_prev[0]) LEDR[7:0] <= rx_data;
    end

    always @(posedge CLOCK_50) begin
        if (!KEY[0] && !tx_busy) begin
            tx_data <= SW[7:0];
            tx_start <= 1'b1;
            LEDG <= tx_data;
        end else tx_start <= 1'b0;
    end

    uart_tx_self_contained tx_inst (
        .clk(CLOCK_50), .start(tx_start), .busy(tx_busy),
        .data(tx_data), .tx_line(UART_TXD)
    );
    uart_rx_self_contained rx_inst (
        .clk(CLOCK_50), .rx_line(UART_RXD), .data(rx_data), .busy(rx_busy)
    );
endmodule

module uart_tx_self_contained (
    input  wire clk,
    input  wire start,
    input  wire [7:0] data,
    output reg  busy,
    output reg  tx_line
);
    reg tx_flag;
    reg [12:0] prescaler;
    reg [3:0] index;
    reg [9:0] frame;
    always @(posedge clk) begin
        if (!tx_flag && start) begin
            tx_flag <= 1'b1; busy <= 1'b1;
            frame <= {1'b1,data,1'b0}; prescaler <= 0; index <= 0;
        end else if (tx_flag) begin
            if (prescaler == 2607) begin
                tx_line <= frame[index];
                if(index<9) index<=index+1;
                else begin tx_flag<=0;busy<=0;index<=0;end
                prescaler<=0;
            end else prescaler<=prescaler+1;
        end
    end
endmodule

module uart_rx_self_contained (
    input  wire clk,
    input  wire rx_line,
    output reg [7:0] data,
    output reg busy
);
    reg rx_flag;
    reg [12:0] prescaler;
    reg [3:0] index;
    reg [9:0] frame;
    always @(posedge clk) begin
        if (!rx_flag && !rx_line) begin
            rx_flag<=1'b1;busy<=1'b1;prescaler<=0;index<=0;
        end else if(rx_flag) begin
            frame[index]<=rx_line;
            if(prescaler==2500) begin
                if(index<9) index<=index+1;
                else begin
                    if(frame[0]==0 && frame[9]==1) data<=frame[8:1];
                    else data<=0;
                    rx_flag<=0;busy<=0;index<=0;
                end
                prescaler<=0;
            end else prescaler<=prescaler+1;
        end
    end
endmodule
