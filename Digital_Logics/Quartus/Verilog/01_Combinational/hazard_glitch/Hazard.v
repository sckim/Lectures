module qsch_01_combinational_hazard_glitch_hazard (
    input wire B,
    input wire A,
    input wire C,
    output wire F,
    output wire D,
    output wire E,
    output wire B1
);
    assign B1 = ~B;
    assign D = A & B1;
    assign E = B & C;
    assign F = D | E;
endmodule
