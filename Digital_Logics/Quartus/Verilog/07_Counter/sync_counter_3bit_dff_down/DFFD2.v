// Verilog-2001 equivalent of the 3-bit synchronous DFF down-counter.
module qsch_07_counter_sync_counter_3bit_dff_down_dffd2(
    input  ClrN,
    input  Clock,
    output Dc,
    output Db,
    output Da
);
    reg [2:0] state;

    assign {Dc, Db, Da} = state;

    always @(posedge Clock or negedge ClrN) begin
        if (!ClrN)
            state <= 3'b000;
        else begin
            state[0] <= ~state[0];
            state[1] <= state[1] ^ ~state[0];
            state[2] <= state[2] ^ (~state[1] & ~state[0]);
        end
    end
endmodule
