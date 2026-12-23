module qsch_08_statemachine_seq_analysis_jk_74112_seq_exam (
    input  wire A,
    input  wire SetN,
    input  wire Cp,
    output reg  Q0,
    output wire Q1,
    output wire J1,
    output wire K1
);
    reg q1_reg;
    assign J1 = A & q1_reg;
    assign K1 = A & Q0;
    assign Q1 = q1_reg;
    always @(negedge Cp or negedge SetN) begin
        if (!SetN) Q0 <= 1'b0;
        else Q0 <= ~Q0;
    end
    always @(negedge Q0 or negedge SetN) begin
        if (!SetN) q1_reg <= 1'b0;
        else begin
            if (J1 & ~q1_reg) q1_reg <= 1'b1;
            else if (K1 & q1_reg) q1_reg <= 1'b0;
        end
    end
endmodule
