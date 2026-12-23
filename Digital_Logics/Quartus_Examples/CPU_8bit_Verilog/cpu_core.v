// cpu_core.v: 8-bit accumulator CPU datapath (PC, IR, ACC, Z, OUT) + control unit
module cpu_core (
    input        clk,
    input        rst,          // active-high
    output [7:0] out_reg_o,    // Output port updated by the OUT instruction
    output       halted,
    output [3:0] pc_o,
    output [7:0] ir_o,
    output [7:0] acc_o,
    output       z_o,
    output [1:0] state_o
);
    reg  [3:0] pc;
    reg  [7:0] ir, acc, out_reg;
    reg        z;

    wire [7:0] rom_data, ram_rdata, alu_y;
    wire       alu_zero;
    wire       ir_load, pc_inc, pc_load, acc_load, flag_load, ram_we, out_load, b_sel;
    wire [2:0] alu_op;

    wire [3:0] opcode  = ir[7:4];
    wire [3:0] operand = ir[3:0];
    wire [7:0] alu_b   = b_sel ? {4'b0000, operand} : ram_rdata;

    cpu_rom  u_rom  (.addr(pc), .data(rom_data));
    cpu_ram  u_ram  (.clk(clk), .we(ram_we), .addr(operand), .wdata(acc), .rdata(ram_rdata));
    cpu_alu  u_alu  (.a(acc), .b(alu_b), .alu_op(alu_op), .y(alu_y), .zero(alu_zero));
    cpu_ctrl u_ctrl (.clk(clk), .rst(rst), .opcode(opcode), .z(z),
                     .ir_load(ir_load), .pc_inc(pc_inc), .pc_load(pc_load),
                     .acc_load(acc_load), .flag_load(flag_load), .ram_we(ram_we),
                     .out_load(out_load), .b_sel(b_sel), .alu_op(alu_op),
                     .halted(halted), .state(state_o));

    // Registers (control signals serve as enables)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pc <= 4'h0; ir <= 8'h00; acc <= 8'h00; z <= 1'b0; out_reg <= 8'h00;
        end else begin
            if (ir_load)    ir  <= rom_data;
            if (pc_load)    pc  <= operand;
            else if (pc_inc) pc <= pc + 4'd1;
            if (acc_load)   acc <= alu_y;
            if (flag_load)  z   <= alu_zero;
            if (out_load)   out_reg <= acc;
        end
    end

    assign out_reg_o = out_reg;
    assign pc_o  = pc;
    assign ir_o  = ir;
    assign acc_o = acc;
    assign z_o   = z;
endmodule
