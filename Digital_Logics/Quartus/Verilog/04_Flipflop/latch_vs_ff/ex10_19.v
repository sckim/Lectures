module qsch_04_flipflop_latch_vs_ff_ex10_19 (
    input wire D,
    input wire E,
    input wire Cp,
    input wire Clr_n,
    output wire Q1,
    output wire Q2,
    output wire Q3
);
    reg latch_q;
    reg enabled_ff_q;
    reg jk_ff_q;

    assign Q1 = latch_q;
    assign Q2 = enabled_ff_q;
    assign Q3 = jk_ff_q;

    always @* begin
        if (E)
            latch_q = D;
    end

    always @(posedge Cp or negedge Clr_n) begin
        if (!Clr_n)
            enabled_ff_q <= 1'b0;
        else if (E)
            enabled_ff_q <= D;
    end

    always @(posedge Cp or negedge Clr_n) begin
        if (!Clr_n)
            jk_ff_q <= 1'b0;
        else if (!D)
            jk_ff_q <= 1'b0;
        else
            jk_ff_q <= ~jk_ff_q;
    end
endmodule
