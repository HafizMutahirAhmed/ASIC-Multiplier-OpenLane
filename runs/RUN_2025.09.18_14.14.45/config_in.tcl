set ::env(DESIGN_NAME) {Multiplier}
set ::env(VERILOG_FILES) [glob $::env(DESIGN_DIR)/src/*.sv]
set ::env(CLOCK_PORT) "clk"
set ::env(CLOCK_PERIOD) "10.0"

set ::env(DESIGN_IS_CORE) {1}

# use absolute sizing and give a bigger core area (units: microns)
set ::env(FP_SIZING) "absolute"

# die + core area (must both be set)
set ::env(DIE_AREA) "0.0 0.0 220.0 220.0"
set ::env(CORE_AREA) "10.0 10.0 210.0 210.0"

# keep default PDN auto adjust on (helps tuning power grid)
set ::env(FP_PDN_AUTO_ADJUST) "1"

# Reduce desired placement density so placer spreads cells wider
set ::env(PL_TARGET_DENSITY) "0.50"   
# default is 0.55; lower = less dense

# Also you may lower core-util (when using relative sizing)
set ::env(FP_CORE_UTIL) "40"     

set ::env(FP_PDN_VPITCH) "100.0"
set ::env(FP_PDN_HPITCH) "100.0"
set ::env(FP_PDN_VOFFSET) "10.0"
set ::env(FP_PDN_HOFFSET) "10.0"

set tech_specific_config "$::env(DESIGN_DIR)/$::env(PDK)_$::env(STD_CELL_LIBRARY)_config.tcl"
if { [file exists $tech_specific_config] == 1 } {
    source $tech_specific_config
}
