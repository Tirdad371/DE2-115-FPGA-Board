
# (C) 2001-2025 Altera Corporation. All rights reserved.
# Your use of Altera Corporation's design tools, logic functions and 
# other software and tools, and its AMPP partner logic functions, and 
# any output files any of the foregoing (including device programming 
# or simulation files), and any associated documentation or information 
# are expressly subject to the terms and conditions of the Altera 
# Program License Subscription Agreement, Altera MegaCore Function 
# License Agreement, or other applicable license agreement, including, 
# without limitation, that your use is for the sole purpose of 
# programming logic devices manufactured by Altera and sold by Altera 
# or its authorized distributors. Please refer to the applicable 
# agreement for further details.

# ACDS 13.0sp1 232 win32 2025.03.01.17:57:39

# ----------------------------------------
# Auto-generated simulation script

# ----------------------------------------
# Initialize the variable
if ![info exists SYSTEM_INSTANCE_NAME] { 
  set SYSTEM_INSTANCE_NAME ""
} elseif { ![ string match "" $SYSTEM_INSTANCE_NAME ] } { 
  set SYSTEM_INSTANCE_NAME "/$SYSTEM_INSTANCE_NAME"
} 

if ![info exists TOP_LEVEL_NAME] { 
  set TOP_LEVEL_NAME "nios_simple"
} 

if ![info exists QSYS_SIMDIR] { 
  set QSYS_SIMDIR "./../"
} 

if ![info exists QUARTUS_INSTALL_DIR] { 
  set QUARTUS_INSTALL_DIR "E:/1-downloads/quartus/installation/quartus/"
} 

set Aldec "Riviera"
if { [ string match "*Active-HDL*" [ vsim -version ] ] } {
  set Aldec "Active"
}

if { [ string match "Active" $Aldec ] } {
  scripterconf -tcl
  createdesign "$TOP_LEVEL_NAME"  "."
  opendesign "$TOP_LEVEL_NAME"
}

# ----------------------------------------
# Copy ROM/RAM files to simulation directory
alias file_copy {
  echo "\[exec\] file_copy"
}

# ----------------------------------------
# Create compilation libraries
proc ensure_lib { lib } { if ![file isdirectory $lib] { vlib $lib } }
ensure_lib      ./libraries     
ensure_lib      ./libraries/work
vmap       work ./libraries/work
ensure_lib                  ./libraries/altera_ver      
vmap       altera_ver       ./libraries/altera_ver      
ensure_lib                  ./libraries/lpm_ver         
vmap       lpm_ver          ./libraries/lpm_ver         
ensure_lib                  ./libraries/sgate_ver       
vmap       sgate_ver        ./libraries/sgate_ver       
ensure_lib                  ./libraries/altera_mf_ver   
vmap       altera_mf_ver    ./libraries/altera_mf_ver   
ensure_lib                  ./libraries/altera_lnsim_ver
vmap       altera_lnsim_ver ./libraries/altera_lnsim_ver
ensure_lib                  ./libraries/cycloneive_ver  
vmap       cycloneive_ver   ./libraries/cycloneive_ver  
ensure_lib                         ./libraries/jtag_uart              
vmap       jtag_uart               ./libraries/jtag_uart              
ensure_lib                         ./libraries/fifo_to_pixel_converter
vmap       fifo_to_pixel_converter ./libraries/fifo_to_pixel_converter
ensure_lib                         ./libraries/video_sync_generator   
vmap       video_sync_generator    ./libraries/video_sync_generator   
ensure_lib                         ./libraries/pixel_converter        
vmap       pixel_converter         ./libraries/pixel_converter        
ensure_lib                         ./libraries/timing_adapter         
vmap       timing_adapter          ./libraries/timing_adapter         
ensure_lib                         ./libraries/fifo                   
vmap       fifo                    ./libraries/fifo                   
ensure_lib                         ./libraries/sgdma_pixel            
vmap       sgdma_pixel             ./libraries/sgdma_pixel            
ensure_lib                         ./libraries/sdram                  
vmap       sdram                   ./libraries/sdram                  
ensure_lib                         ./libraries/pll                    
vmap       pll                     ./libraries/pll                    

# ----------------------------------------
# Compile device library files
alias dev_com {
  echo "\[exec\] dev_com"
  vlog +define+SKIP_KEYWORDS_PRAGMA "$QUARTUS_INSTALL_DIR/eda/sim_lib/altera_primitives.v" -work altera_ver      
  vlog                              "$QUARTUS_INSTALL_DIR/eda/sim_lib/220model.v"          -work lpm_ver         
  vlog                              "$QUARTUS_INSTALL_DIR/eda/sim_lib/sgate.v"             -work sgate_ver       
  vlog                              "$QUARTUS_INSTALL_DIR/eda/sim_lib/altera_mf.v"         -work altera_mf_ver   
  vlog                              "$QUARTUS_INSTALL_DIR/eda/sim_lib/altera_lnsim.sv"     -work altera_lnsim_ver
  vlog                              "$QUARTUS_INSTALL_DIR/eda/sim_lib/cycloneive_atoms.v"  -work cycloneive_ver  
}

# ----------------------------------------
# Compile the design files in correct order
alias com {
  echo "\[exec\] com"
  vlog "$QSYS_SIMDIR/submodules/nios_simple_jtag_uart.v"                    -work jtag_uart              
  vlog "$QSYS_SIMDIR/submodules/nios_simple_fifo_to_pixel_converter.v"      -work fifo_to_pixel_converter
  vlog "$QSYS_SIMDIR/submodules/nios_simple_fifo_to_pixel_converter_fifo.v" -work fifo_to_pixel_converter
  vlog "$QSYS_SIMDIR/submodules/nios_simple_video_sync_generator.vo"        -work video_sync_generator   
  vlog "$QSYS_SIMDIR/submodules/nios_simple_pixel_converter.vo"             -work pixel_converter        
  vlog "$QSYS_SIMDIR/submodules/nios_simple_timing_adapter.v"               -work timing_adapter         
  vlog "$QSYS_SIMDIR/submodules/nios_simple_fifo.v"                         -work fifo                   
  vlog "$QSYS_SIMDIR/submodules/nios_simple_sgdma_pixel.v"                  -work sgdma_pixel            
  vlog "$QSYS_SIMDIR/submodules/nios_simple_sdram.v"                        -work sdram                  
  vlog "$QSYS_SIMDIR/submodules/nios_simple_sdram_test_component.v"         -work sdram                  
  vlog "$QSYS_SIMDIR/submodules/nios_simple_pll.vo"                         -work pll                    
  vlog "$QSYS_SIMDIR/nios_simple.v"                                                                      
}

# ----------------------------------------
# Elaborate top level design
alias elab {
  echo "\[exec\] elab"
  vsim +access +r  -t ps -L work -L jtag_uart -L fifo_to_pixel_converter -L video_sync_generator -L pixel_converter -L timing_adapter -L fifo -L sgdma_pixel -L sdram -L pll -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cycloneive_ver $TOP_LEVEL_NAME
}

# ----------------------------------------
# Elaborate the top level design with -dbg -O2 option
alias elab_debug {
  echo "\[exec\] elab_debug"
  vsim -dbg -O2 +access +r -t ps -L work -L jtag_uart -L fifo_to_pixel_converter -L video_sync_generator -L pixel_converter -L timing_adapter -L fifo -L sgdma_pixel -L sdram -L pll -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cycloneive_ver $TOP_LEVEL_NAME
}

# ----------------------------------------
# Compile all the design files and elaborate the top level design
alias ld "
  dev_com
  com
  elab
"

# ----------------------------------------
# Compile all the design files and elaborate the top level design with -dbg -O2
alias ld_debug "
  dev_com
  com
  elab_debug
"

# ----------------------------------------
# Print out user commmand line aliases
alias h {
  echo "List Of Command Line Aliases"
  echo
  echo "file_copy                     -- Copy ROM/RAM files to simulation directory"
  echo
  echo "dev_com                       -- Compile device library files"
  echo
  echo "com                           -- Compile the design files in correct order"
  echo
  echo "elab                          -- Elaborate top level design"
  echo
  echo "elab_debug                    -- Elaborate the top level design with -dbg -O2 option"
  echo
  echo "ld                            -- Compile all the design files and elaborate the top level design"
  echo
  echo "ld_debug                      -- Compile all the design files and elaborate the top level design with -dbg -O2"
  echo
  echo 
  echo
  echo "List Of Variables"
  echo
  echo "TOP_LEVEL_NAME                -- Top level module name."
  echo
  echo "SYSTEM_INSTANCE_NAME          -- Instantiated system module name inside top level module."
  echo
  echo "QSYS_SIMDIR                   -- Qsys base simulation directory."
  echo
  echo "QUARTUS_INSTALL_DIR           -- Quartus installation directory."
}
file_copy
h
