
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
# ncsim - auto-generated simulation script

# ----------------------------------------
# initialize variables
TOP_LEVEL_NAME="nios_simple"
QSYS_SIMDIR="./../"
QUARTUS_INSTALL_DIR="E:/1-downloads/quartus/installation/quartus/"
SKIP_FILE_COPY=0
SKIP_DEV_COM=0
SKIP_COM=0
SKIP_ELAB=0
SKIP_SIM=0
USER_DEFINED_ELAB_OPTIONS=""
USER_DEFINED_SIM_OPTIONS="-input \"@run 100; exit\""

# ----------------------------------------
# overwrite variables - DO NOT MODIFY!
# This block evaluates each command line argument, typically used for 
# overwriting variables. An example usage:
#   sh <simulator>_setup.sh SKIP_ELAB=1 SKIP_SIM=1
for expression in "$@"; do
  eval $expression
  if [ $? -ne 0 ]; then
    echo "Error: This command line argument, \"$expression\", is/has an invalid expression." >&2
    exit $?
  fi
done

# ----------------------------------------
# create compilation libraries
mkdir -p ./libraries/work/
mkdir -p ./libraries/jtag_uart/
mkdir -p ./libraries/fifo_to_pixel_converter/
mkdir -p ./libraries/video_sync_generator/
mkdir -p ./libraries/pixel_converter/
mkdir -p ./libraries/timing_adapter/
mkdir -p ./libraries/fifo/
mkdir -p ./libraries/sgdma_pixel/
mkdir -p ./libraries/sdram/
mkdir -p ./libraries/pll/
mkdir -p ./libraries/altera_ver/
mkdir -p ./libraries/lpm_ver/
mkdir -p ./libraries/sgate_ver/
mkdir -p ./libraries/altera_mf_ver/
mkdir -p ./libraries/altera_lnsim_ver/
mkdir -p ./libraries/cycloneive_ver/

# ----------------------------------------
# copy RAM/ROM files to simulation directory

# ----------------------------------------
# compile device library files
if [ $SKIP_DEV_COM -eq 0 ]; then
  ncvlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/altera_primitives.v" -work altera_ver      
  ncvlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/220model.v"          -work lpm_ver         
  ncvlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/sgate.v"             -work sgate_ver       
  ncvlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/altera_mf.v"         -work altera_mf_ver   
  ncvlog -sv "$QUARTUS_INSTALL_DIR/eda/sim_lib/altera_lnsim.sv"     -work altera_lnsim_ver
  ncvlog     "$QUARTUS_INSTALL_DIR/eda/sim_lib/cycloneive_atoms.v"  -work cycloneive_ver  
fi

# ----------------------------------------
# compile design files in correct order
if [ $SKIP_COM -eq 0 ]; then
  ncvlog "$QSYS_SIMDIR/submodules/nios_simple_jtag_uart.v"                    -work jtag_uart               -cdslib ./cds_libs/jtag_uart.cds.lib              
  ncvlog "$QSYS_SIMDIR/submodules/nios_simple_fifo_to_pixel_converter.v"      -work fifo_to_pixel_converter -cdslib ./cds_libs/fifo_to_pixel_converter.cds.lib
  ncvlog "$QSYS_SIMDIR/submodules/nios_simple_fifo_to_pixel_converter_fifo.v" -work fifo_to_pixel_converter -cdslib ./cds_libs/fifo_to_pixel_converter.cds.lib
  ncvlog "$QSYS_SIMDIR/submodules/nios_simple_video_sync_generator.vo"        -work video_sync_generator    -cdslib ./cds_libs/video_sync_generator.cds.lib   
  ncvlog "$QSYS_SIMDIR/submodules/nios_simple_pixel_converter.vo"             -work pixel_converter         -cdslib ./cds_libs/pixel_converter.cds.lib        
  ncvlog "$QSYS_SIMDIR/submodules/nios_simple_timing_adapter.v"               -work timing_adapter          -cdslib ./cds_libs/timing_adapter.cds.lib         
  ncvlog "$QSYS_SIMDIR/submodules/nios_simple_fifo.v"                         -work fifo                    -cdslib ./cds_libs/fifo.cds.lib                   
  ncvlog "$QSYS_SIMDIR/submodules/nios_simple_sgdma_pixel.v"                  -work sgdma_pixel             -cdslib ./cds_libs/sgdma_pixel.cds.lib            
  ncvlog "$QSYS_SIMDIR/submodules/nios_simple_sdram.v"                        -work sdram                   -cdslib ./cds_libs/sdram.cds.lib                  
  ncvlog "$QSYS_SIMDIR/submodules/nios_simple_sdram_test_component.v"         -work sdram                   -cdslib ./cds_libs/sdram.cds.lib                  
  ncvlog "$QSYS_SIMDIR/submodules/nios_simple_pll.vo"                         -work pll                     -cdslib ./cds_libs/pll.cds.lib                    
  ncvlog "$QSYS_SIMDIR/nios_simple.v"                                                                                                                         
fi

# ----------------------------------------
# elaborate top level design
if [ $SKIP_ELAB -eq 0 ]; then
  ncelab -access +w+r+c -namemap_mixgen $USER_DEFINED_ELAB_OPTIONS $TOP_LEVEL_NAME
fi

# ----------------------------------------
# simulate
if [ $SKIP_SIM -eq 0 ]; then
  eval ncsim -licqueue $USER_DEFINED_SIM_OPTIONS $TOP_LEVEL_NAME
fi
