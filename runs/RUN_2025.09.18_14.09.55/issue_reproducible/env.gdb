set env BOTTOM_MARGIN_MULT 4
set env CLOCK_PERIOD 10.0
set env CLOCK_PORT clk
set env CORE_AREA 0.0 0.0 200.0 200.0
set env CURRENT_DEF 0
set env CURRENT_NETLIST ./results/synthesis/Multiplier.v
set env CURRENT_ODB 0
set env CURRENT_POWERED_NETLIST 0
set env CURRENT_SDC openlane/scripts/base.sdc
set env DESIGN_NAME Multiplier
set env FP_ASPECT_RATIO 1
set env FP_CORE_UTIL 40
set env FP_PDN_ENABLE_GLOBAL_CONNECTIONS 1
set env FP_PDN_ENABLE_MACROS_GRID 1
set env FP_SIZING absolute
set env IO_PCT 0.2
set env LEFT_MARGIN_MULT 12
set env LIB_SYNTH_COMPLETE pdk/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
set env LIB_TYPICAL pdk/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
set env MAX_FANOUT_CONSTRAINT 10
set env MAX_TRANSITION_CONSTRAINT 0.75
set env MERGED_LEF ./tmp/merged.nom.lef
set env OUTPUT_CAP_LOAD 33.442
set env PACKAGED_SCRIPT_0 openlane/scripts/openroad/floorplan.tcl
set env PACKAGED_SCRIPT_1 openlane/scripts/openroad/common/io.tcl
set env PACKAGED_SCRIPT_2 openlane/scripts/base.sdc
set env PACKAGED_SCRIPT_3 ./tmp/floorplan/3-initial_fp.sdc
set env PACKAGED_SCRIPT_4 openlane/scripts/openroad/common/set_global_connections.tcl
set env PLACE_SITE unithd
set env PLACE_SITE_HEIGHT 2.720
set env PLACE_SITE_WIDTH 0.460
set env PROCESS_CORNER nom
set env RIGHT_MARGIN_MULT 12
set env SAVE_DEF ./tmp/floorplan/3-initial_fp.def
set env SAVE_NETLIST ./out.v
set env SAVE_ODB ./tmp/floorplan/3-initial_fp.odb
set env SAVE_SDC ./tmp/floorplan/3-initial_fp.sdc
set env SCRIPTS_DIR openlane/scripts
set env STA_PRE_CTS 1
set env STD_CELL_GROUND_PINS VGND VNB
set env STD_CELL_POWER_PINS VPWR VPB
set env SYNTH_CLOCK_TRANSITION 0.15
set env SYNTH_CLOCK_UNCERTAINTY 0.25
set env SYNTH_DRIVING_CELL sky130_fd_sc_hd__inv_2
set env SYNTH_DRIVING_CELL_PIN Y
set env SYNTH_TIEHI_PORT sky130_fd_sc_hd__conb_1 HI
set env SYNTH_TIELO_PORT sky130_fd_sc_hd__conb_1 LO
set env SYNTH_TIMING_DERATE 0.05
set env TOP_MARGIN_MULT 4
set env TRACKS_INFO_FILE_PROCESSED ./tmp/routing/config.tracks
set env fp_report_prefix ./reports/floorplan/3-initial_fp