# assign_pins.tcl : assign DE1-SoC pins to the myCPU project and save them to myCPU.qsf
# Run from the project folder:  quartus_sh -t assign_pins.tcl
# Pin list: common DE1_SoC_pins.tcl (CLOCK_50, KEY, SW, LEDR, HEX0-5; 67 pins, 3.3-V LVTTL)
project_open myCPU
source D:/00_Github/50_My_Textbooks/Digital_Textbook/3_labs/verilog/common/DE1_SoC_pins.tcl
export_assignments
project_close
