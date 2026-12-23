// State-machine equivalent for ch14_1 BDF.
// Detected sequence is 101, with clocked Moore-style output.
module qsch_08_statemachine_detector_101_ch14_1 (
    input  wire clk,
    input  wire clr_n,
    input  wire x,
    output reg  z
);
    reg [1:0] state;

    always @(posedge clk or negedge clr_n) begin
        if (!clr_n) begin
            state <= 2'b00;
            z <= 1'b0;
        end else begin
            case (state)
                2'b00: begin
                    state <= x ? 2'b01 : 2'b00;
                    z <= 1'b0;
                end
                2'b01: begin
                    state <= x ? 2'b01 : 2'b10;
                    z <= 1'b0;
                end
                default: begin
                    state <= x ? 2'b01 : 2'b00;
                    z <= x;
                end
            endcase
        end
    end
endmodule
