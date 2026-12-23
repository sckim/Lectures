module qsch_08_statemachine_detector_101_demo_seq_detector (
    input  wire X,
    input  wire ClrN,
    input  wire CLK,
    output reg  Z
);
    reg [1:0] state;

    always @(posedge CLK or negedge ClrN) begin
        if (!ClrN) begin
            state <= 2'b00;
            Z <= 1'b0;
        end else begin
            case (state)
                2'b00: begin state <= X ? 2'b01 : 2'b00; Z <= 1'b0; end
                2'b01: begin state <= X ? 2'b01 : 2'b10; Z <= 1'b0; end
                default: begin state <= X ? 2'b01 : 2'b00; Z <= X; end
            endcase
        end
    end
endmodule
