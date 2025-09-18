
set ::env(DESIGN_NAME) {Multiplier}
set ::env(VERILOG_FILES) [glob $::env(DESIGN_DIR)/src/*.sv]
set ::env(CLOCK_PORT) "clk"
set ::env(CLOCK_PERIOD) "10.0"

set ::env(DESIGN_IS_CORE) {1}

# use absolute sizing and give a bigger core area (units: microns)

set ::env(FP_SIZING) "absolute"

# core area: "x0 y0 x1 y1" — make it significantly larger than current ~35x33

set ::env(CORE_AREA) "0.0 0.0 200.0 200.0"


# keep default PDN auto adjust on (helps tuning power grid)

set ::env(FP_PDN_AUTO_ADJUST) "1"

# Reduce desired placement density so placer spreads cells wider

set ::env(PL_TARGET_DENSITY) "0.50"   
# default is 0.55; lower = less dense

# Also you may lower core-util (when using relative sizing)

set ::env(FP_CORE_UTIL) "40"     
     # percent (if FP_SIZING == "relative")

set ::env(FP_PDN_VPITCH) "100.0"
set ::env(FP_PDN_HPITCH) "100.0"
set ::env(FP_PDN_VOFFSET) "10.0"
set ::env(FP_PDN_HOFFSET) "10.0"


set tech_specific_config "$::env(DESIGN_DIR)/$::env(PDK)_$::env(STD_CELL_LIBRARY)_config.tcl"
if { [file exists $tech_specific_config] == 1 } {
    source $tech_specific_config
}
