# 8비트 누산기 CPU (디지털시스템 마지막 주 시연용)

- 구성: cpu_alu(조합), cpu_rom/cpu_ram(메모리), cpu_ctrl(멀티사이클 FSM), cpu_core(데이터패스)
- 명령어 형식 8비트: [7:4] opcode, [3:0] operand(주소/즉치)
- 명령어 12개: NOP 0, LDI 1, LDA 2, STA 3, ADD 4, SUB 5, AND 6, OR 7, JMP 8, JZ 9, JNZ A, OUT B, HLT F
- Z 플래그: LDI/LDA/ADD/SUB/AND/OR에서 갱신, STA/JMP/OUT에서는 유지
- 시뮬레이션(iverilog): `iverilog -g2001 -o sim tb_cpu_core.v cpu_*.v && vvp sim`  → PASS: 1+…+10 = 55 (237 클록)
- Quartus Lite 18.1: DE1_SoC_cpu_top.v를 최상위로 하고 공통 핀 파일(.qsf)을 적용한다. 보드 동작은 확인하지 않았다.
