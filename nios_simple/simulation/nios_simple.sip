set_global_assignment -entity "nios_simple" -library "lib_nios_simple" -name IP_TOOL_NAME "Qsys"
set_global_assignment -entity "nios_simple" -library "lib_nios_simple" -name IP_TOOL_VERSION "13.0sp1"
set_global_assignment -entity "nios_simple" -library "lib_nios_simple" -name IP_TOOL_ENV "Qsys"
set_global_assignment -library "lib_nios_simple" -name SPD_FILE [file join $::quartus(sip_path) "../../nios_simple.spd"]
set_global_assignment -library "lib_nios_simple" -name MISC_FILE [file join $::quartus(sip_path) "../../nios_simple.qsys"]

set_global_assignment -library "lib_nios_simple" -name MISC_FILE [file join $::quartus(sip_path) "nios_simple.v"]
set_global_assignment -library "lib_nios_simple" -name MISC_FILE [file join $::quartus(sip_path) "submodules/nios_simple_jtag_uart.v"]
set_global_assignment -library "lib_nios_simple" -name MISC_FILE [file join $::quartus(sip_path) "submodules/nios_simple_fifo_to_pixel_converter.v"]
set_global_assignment -library "lib_nios_simple" -name MISC_FILE [file join $::quartus(sip_path) "submodules/nios_simple_fifo_to_pixel_converter_fifo.v"]
set_global_assignment -library "lib_nios_simple" -name MISC_FILE [file join $::quartus(sip_path) "submodules/nios_simple_video_sync_generator.vo"]
set_global_assignment -library "lib_nios_simple" -name MISC_FILE [file join $::quartus(sip_path) "submodules/nios_simple_pixel_converter.vo"]
set_global_assignment -library "lib_nios_simple" -name MISC_FILE [file join $::quartus(sip_path) "submodules/nios_simple_timing_adapter.v"]
set_global_assignment -library "lib_nios_simple" -name MISC_FILE [file join $::quartus(sip_path) "submodules/nios_simple_fifo.v"]
set_global_assignment -library "lib_nios_simple" -name MISC_FILE [file join $::quartus(sip_path) "submodules/nios_simple_sgdma_pixel.v"]
set_global_assignment -library "lib_nios_simple" -name MISC_FILE [file join $::quartus(sip_path) "submodules/nios_simple_sdram.v"]
set_global_assignment -library "lib_nios_simple" -name MISC_FILE [file join $::quartus(sip_path) "submodules/nios_simple_sdram_test_component.v"]
set_global_assignment -library "lib_nios_simple" -name MISC_FILE [file join $::quartus(sip_path) "submodules/nios_simple_pll.vo"]
