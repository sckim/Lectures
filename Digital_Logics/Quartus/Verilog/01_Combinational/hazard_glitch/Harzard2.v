module qsch_01_combinational_hazard_glitch_harzard2 (
    input wire A,
    input wire B,
    input wire C,
    output wire F
);
    assign F = (~B & A) | (B & C);
endmodule
