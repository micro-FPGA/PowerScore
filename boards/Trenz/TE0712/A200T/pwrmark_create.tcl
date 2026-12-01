#
# Create project
#
create_project PwrMark ./PwrMark -part xc7a200tfbg484-1 -force

#
# 
#
source ../project_create.tcl

#
# set chains count
#
startgroup
set_property CONFIG.C_NUM_CHAINS {200} [get_bd_cells pwrmark_0]
endgroup
