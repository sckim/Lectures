// Verilog-2001 equivalent of the 3-bit synchronous DFF up-counter.
module qsch_07_counter_sync_counter_3bit_dff_up_dffu(
    input  crln,
    input  clock,
    output Dc,
    output Db,
    output Da
);
    reg [2:0] state;

    assign {Dc, Db, Da} = state;

    always @(posedge clock or negedge crln) begin
        if (!crln)
            state <= 3'b000;
        else begin
            state[0] <= ~state[0];
            state[1] <= state[1] ^ state[0];
            state[2] <= state[2] ^ (state[1] & state[0]);
        end
    end
endmodule
