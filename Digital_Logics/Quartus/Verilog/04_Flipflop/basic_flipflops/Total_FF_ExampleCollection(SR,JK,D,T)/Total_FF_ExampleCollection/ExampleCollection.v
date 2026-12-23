module qsch_04_flipflop_basic_flipflops_total_ff_examplecollection_sr_jk_d_t_total_ff_examplecollection_examplecollection (
    input wire CP_sr,
    input wire S,
    input wire R,
    input wire J,
    input wire K,
    input wire CP_jk,
    input wire D,
    input wire CP_d,
    input wire T,
    input wire CP_t,
    input wire ClrN_t,
    input wire ClrN_j,
    output wire Q_sr_n,
    output wire Q_sr,
    output wire Q_jk,
    output wire Q_d,
    output wire Q_d_n,
    output wire Q_t
);
    reg sr_state;
    reg d_state;
    reg jk_state;
    reg t_state;

    assign Q_sr = sr_state;
    assign Q_sr_n = ~sr_state;
    assign Q_d = d_state;
    assign Q_d_n = ~d_state;
    assign Q_jk = jk_state;
    assign Q_t = t_state;

    always @* begin
        if (CP_sr) begin
            case ({S, R})
                2'b10: sr_state = 1'b1;
                2'b01: sr_state = 1'b0;
                2'b00: sr_state = sr_state;
                default: sr_state = 1'bx;
            endcase
        end
    end

    always @* begin
        if (CP_d)
            d_state = D;
    end

    always @(posedge CP_jk or negedge ClrN_j) begin
        if (!ClrN_j)
            jk_state <= 1'b0;
        else begin
            case ({J, K})
                2'b00: jk_state <= jk_state;
                2'b01: jk_state <= 1'b0;
                2'b10: jk_state <= 1'b1;
                2'b11: jk_state <= ~jk_state;
                default: jk_state <= 1'bx;
            endcase
        end
    end

    always @(posedge CP_t or negedge ClrN_t) begin
        if (!ClrN_t)
            t_state <= 1'b0;
        else if (T)
            t_state <= ~t_state;
    end
endmodule
