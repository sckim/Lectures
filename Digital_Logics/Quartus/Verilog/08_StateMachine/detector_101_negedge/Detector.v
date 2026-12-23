module qsch_08_statemachine_detector_101_negedge_detector (
    input  wire X,
    input  wire CLK,
    output wire Z
);
    reg [1:0] state;
    always @(negedge CLK) begin
        case (state)
            2'b00: state <= X ? 2'b01 : 2'b00;
            2'b01: state <= X ? 2'b01 : 2'b10;
            default: state <= X ? 2'b01 : 2'b00;
        endcase
    end
    assign Z = (state == 2'b10) && X;
endmodule
