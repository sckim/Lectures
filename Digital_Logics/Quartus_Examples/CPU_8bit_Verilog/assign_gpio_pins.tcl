# assign_gpio_pins.tcl : DE1-SoC JP1(GPIO_0) 핀 2개를 myCPU 프로젝트에 추가한다.
# assign_pins.tcl(공통 67핀) 실행 후, 프로젝트 폴더에서:  quartus_sh -t assign_gpio_pins.tcl
# GPIO_0[3] = PIN_Y18  (SW0 대용)
# GPIO_0[5] = PIN_AK18 (KEY0 대용, 약한 풀업으로 미연결 시 1 유지 = 리셋 해제)
project_open myCPU
set_location_assignment PIN_Y18  -to GPIO_0[3]
set_instance_assignment -name IO_STANDARD "3.3-V LVTTL" -to GPIO_0[3]
set_location_assignment PIN_AK18 -to GPIO_0[5]
set_instance_assignment -name IO_STANDARD "3.3-V LVTTL" -to GPIO_0[5]
set_instance_assignment -name WEAK_PULL_UP_RESISTOR ON -to GPIO_0[5]
export_assignments
project_close
