module qsch_08_statemachine_seq_analysis_jk_jkff_example1 (
    input  wire A,
    input  wire SetN,
    input  wire Cp,
    output reg  Q0,
    output wire K1,
    output wire J1,
    output reg  Q1
);
    assign J1 = A & Q1;
    assign K1 = A & Q0;
    always @(negedge Cp or negedge SetN) begin
        if (!SetN) begin Q0 <= 1'b0; Q1 <= 1'b0; end
        else begin
            Q0 <= ~Q0;
        end
    end
    always @(negedge Q0 or negedge SetN) begin
        if (!SetN) Q1 <= 1'b0;
        else begin
            if (J1 & ~Q1) Q1 <= 1'b1;
            else if (K1 & Q1) Q1 <= 1'b0;
        end
    end
endmodule
