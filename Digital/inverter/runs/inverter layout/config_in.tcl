# Nama desain
set ::env(DESIGN_NAME) "inverter"

# Path verilog
set ::env(VERILOG_FILES) "$::env(DESIGN_DIR)/src/inverter.v"

# --- FLOOPLAN ---
set ::env(FP_SIZING) "absolute"
set ::env(DIE_AREA) "0 0 150 150"
set ::env(CORE_AREA) "15 15 135 135"

set ::env(FP_IO_HLAYER) {met3}
set ::env(FP_IO_VLAYER) {met2}

set ::env(FP_PDN_VPITCH) 40
set ::env(FP_PDN_HPITCH) 40

# --- SYNTHESIS ---
set ::env(GLB_RESIZER_TIMING_OPTIMIZATIONS) 0
set ::env(SYNTH_STRATEGY) "AREA 0"

# --- CLOCK HANDLING (PENTING) ---
# Variable ini harus ada agar script Tcl tidak error "no such variable"
set ::env(CLOCK_PORT) ""
set ::env(CLOCK_NET) ""

# Disable CTS
set ::env(RUN_CTS) 0
