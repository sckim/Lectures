// cpu_rom.v: 16 x 8 instruction ROM (combinational read)
// Instruction format: [7:4] opcode, [3:0] operand (address or immediate)
// Program: Sum 1 through 10 and write the result to the OUT port (55 = 0x37)
module cpu_rom (
    input      [3:0] addr,
    output reg [7:0] data
);
    always @(*) begin
        case (addr)
            4'h0: data = 8'h1A;  // LDI 10   ; ACC = 10
            4'h1: data = 8'h30;  // STA 0    ; M[0] = i   = 10
            4'h2: data = 8'h10;  // LDI 0    ; ACC = 0
            4'h3: data = 8'h31;  // STA 1    ; M[1] = sum = 0
            4'h4: data = 8'h11;  // LDI 1    ; ACC = 1
            4'h5: data = 8'h32;  // STA 2    ; M[2] = 1
            4'h6: data = 8'h21;  // LDA 1    ; ACC = sum         <-- loop
            4'h7: data = 8'h40;  // ADD 0    ; ACC = sum + i
            4'h8: data = 8'h31;  // STA 1    ; sum = ACC
            4'h9: data = 8'h20;  // LDA 0    ; ACC = i
            4'hA: data = 8'h52;  // SUB 2    ; ACC = i - 1 (updates Z)
            4'hB: data = 8'h30;  // STA 0    ; i = ACC (STA does not update Z)
            4'hC: data = 8'hA6;  // JNZ 6    ; loop if i != 0
            4'hD: data = 8'h21;  // LDA 1    ; ACC = sum
            4'hE: data = 8'hB0;  // OUT      ; output register = ACC
            4'hF: data = 8'hF0;  // HLT
            default: data = 8'h00;
        endcase
    end
endmodule
