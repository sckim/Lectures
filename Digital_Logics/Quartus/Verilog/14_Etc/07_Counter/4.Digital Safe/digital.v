// Generated Verilog-2001 equivalent of 14_Etc/07_Counter/4.Digital Safe/digital.bdf
// Reconstructed from the BDF schematic and local hierarchy/documentation.

module _14_Etc_07_Counter_4_Digital_Safe_digital_bdf_a752ede7 (
    input zero,
    input one,
    input two,
    input three,
    input four,
    input five,
    input six,
    input seven,
    input eight,
    input nine,
    output unlock
);
wire clear_n = ~(two | four | five | six | seven | eight);
reg [3:0] code_shift;

// The correct key sequence clocks a 1 through the stages: 3, 1, 9, then 0.
always @(posedge three or negedge clear_n) begin
    if (!clear_n) code_shift[0] <= 1'b0;
    else          code_shift[0] <= 1'b1;
end

always @(posedge one or negedge clear_n) begin
    if (!clear_n) code_shift[1] <= 1'b0;
    else          code_shift[1] <= code_shift[0];
end

always @(posedge nine or negedge clear_n) begin
    if (!clear_n) code_shift[2] <= 1'b0;
    else          code_shift[2] <= code_shift[1];
end

always @(posedge zero or negedge clear_n) begin
    if (!clear_n) code_shift[3] <= 1'b0;
    else          code_shift[3] <= code_shift[2];
end

assign unlock = code_shift[3];
endmodule
