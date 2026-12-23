module qsch_08_statemachine_seq_analysis_dff_seq_analysis1 (
    input  wire Clock,
    input  wire ClrN,
    output reg  Q1,
    output reg  Q2
);
    always @(posedge Clock or negedge ClrN) begin
        if (!ClrN) begin
            Q1 <= 1'b0;
            Q2 <= 1'b0;
        end else begin
            Q1 <= ~Q1;
            Q2 <= Q1 ^ Q2;
        end
    end
endmodule
