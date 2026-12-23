module qsch_00_basic_headlight_logic_headlight (
    input wire A,
    input wire B,
    input wire C,
    output wire Y
);
    assign Y = (A & B) | (A & C);
endmodule
