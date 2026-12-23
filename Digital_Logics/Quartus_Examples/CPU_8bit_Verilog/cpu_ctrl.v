// cpu_ctrl.v: Control unit = multicycle FSM (Moore outputs + opcode decoding)
// States: FETCH -> DECODE -> EXECUTE -> FETCH ...; remains in HALT on HLT.
module cpu_ctrl (
    input            clk,
    input            rst,        // Asynchronous reset, active-high
    input      [3:0] opcode,
    input            z,          // Z flag
    output reg       ir_load,
    output reg       pc_inc,
    output reg       pc_load,
    output reg       acc_load,
    output reg       flag_load,
    output reg       ram_we,
    output reg       out_load,
    output reg       b_sel,      // 0: RAM data, 1: immediate
    output reg [2:0] alu_op,
    output           halted,
    output     [1:0] state
);
    // opcode
    localparam OP_NOP=4'h0, OP_LDI=4'h1, OP_LDA=4'h2, OP_STA=4'h3,
               OP_ADD=4'h4, OP_SUB=4'h5, OP_AND=4'h6, OP_OR =4'h7,
               OP_JMP=4'h8, OP_JZ =4'h9, OP_JNZ=4'hA, OP_OUT=4'hB,
               OP_HLT=4'hF;
    // States
    localparam S_FETCH=2'd0, S_DECODE=2'd1, S_EXEC=2'd2, S_HALT=2'd3;
    // ALU operations
    localparam A_PASSB=3'd0, A_ADD=3'd1, A_SUB=3'd2, A_AND=3'd3, A_OR=3'd4;

    reg [1:0] st, nx;
    assign state  = st;
    assign halted = (st == S_HALT);

    // (1) State register
    always @(posedge clk or posedge rst)
        if (rst) st <= S_FETCH; else st <= nx;

    // (2) Next-state logic
    always @(*) begin
        nx = st;
        case (st)
            S_FETCH:  nx = S_DECODE;
            S_DECODE: nx = (opcode == OP_HLT) ? S_HALT : S_EXEC;
            S_EXEC:   nx = S_FETCH;
            S_HALT:   nx = S_HALT;
        endcase
    end

    // (3) Output logic (control signals)
    always @(*) begin
        ir_load = 0; pc_inc = 0; pc_load = 0; acc_load = 0; flag_load = 0;
        ram_we = 0; out_load = 0; b_sel = 0; alu_op = A_PASSB;
        case (st)
            S_FETCH: begin ir_load = 1; pc_inc = 1; end
            S_EXEC: case (opcode)
                OP_LDI: begin b_sel=1; alu_op=A_PASSB; acc_load=1; flag_load=1; end
                OP_LDA: begin          alu_op=A_PASSB; acc_load=1; flag_load=1; end
                OP_STA: begin ram_we = 1; end
                OP_ADD: begin alu_op=A_ADD; acc_load=1; flag_load=1; end
                OP_SUB: begin alu_op=A_SUB; acc_load=1; flag_load=1; end
                OP_AND: begin alu_op=A_AND; acc_load=1; flag_load=1; end
                OP_OR : begin alu_op=A_OR ; acc_load=1; flag_load=1; end
                OP_JMP: pc_load = 1;
                OP_JZ : pc_load = z;
                OP_JNZ: pc_load = ~z;
                OP_OUT: out_load = 1;
                default: ;   // NOP
            endcase
            default: ;
        endcase
    end
endmodule
