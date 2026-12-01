#
# Create project
#
create_project PwrMark ./PwrMark -part xc2ve3358-ssva1440-2MP-e-S

#
# import files. create BD and wrapper
#
source ../../../ip_repo/AMD/tcl/pwrmark_add_files.tcl
source ../../../ip_repo/AMD/tcl/pwrmark_ve2_bd.tcl
source ../../../ip_repo/AMD/tcl/pwrmark_make_wrapper.tcl

#
# set chains count
#
startgroup
set_property CONFIG.C_NUM_CHAINS {180} [get_bd_cells pwrmark_0]
endgroup

startgroup
set_property -dict [list CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {100.000} ] [get_bd_cells clk_wiz_0]
endgroup

startgroup
set_property -dict [list CONFIG.PS11_CONFIG(PMC_REF_CLK_FREQMHZ) {50} ] $ps_wizard_0
endgroup