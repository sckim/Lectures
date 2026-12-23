module qsch_08_statemachine_seq_srff_example_seq_ex (
    input  wire X,
    input  wire cp,
    input  wire clr_n,
    output wire Y,
    output reg  A,
    output reg  B
);
    always @(posedge cp or negedge clr_n) begin
        if (!clr_n) begin A <= 1'b0; B <= 1'b0; end
        else begin
            if (X) begin A <= 1'b1; B <= 1'b0; end
            else begin A <= 1'b0; B <= 1'b1; end
        end
    end
    assign Y = A | B;
endmodule
