
source [file join [file dirname [info script]] gb_mailbox_cdc_experiment.tcl]
gb_mailbox_cdc_experiment gb_mm2s_mailbox/inst/mb

set base {.*gb_mm2s_mailbox/inst/mb}
set req_src [get_cells -hier -quiet -regexp [format {%s/request_(seq|opcode|addr|data|strb)_reg\[[0-9]+\]} $base]]
set req_dst [get_cells -hier -quiet -regexp [format {%s/d_cmd_(seq|opcode|addr|data|strb)_reg\[[0-9]+\]} $base]]
set rsp_src [get_cells -hier -quiet -regexp [format {%s/response_(seq|code|data)_reg\[[0-9]+\]} $base]]
set rsp_dst [get_cells -hier -quiet -regexp [format {%s/captured_(seq|code|data)_reg\[[0-9]+\]} $base]]
foreach name {req_src req_dst rsp_src rsp_dst} {if {![llength [set $name]]} {error "missing mailbox $name"}}
set_bus_skew 6.9 -from $req_src -to $req_dst
set_bus_skew 6.9 -from $rsp_src -to $rsp_dst
set up0 [get_cells -hier -quiet -regexp [format {%s/d_up_sync_reg\[0\]} $base]]
set up1 [get_cells -hier -quiet -regexp [format {%s/d_up_sync_reg\[1\]} $base]]
if {[llength $up0]!=1 || [llength $up1]!=1 || ![get_property ASYNC_REG $up0] || ![get_property ASYNC_REG $up1]} {error "missing destination reset synchronizer"}
set_false_path -to [get_pins -of_objects $up0 -filter {REF_PIN_NAME == D}]
set reset_cells [get_cells -hier -quiet -regexp {.*gb_mm2s_mailbox/inst/reset_guard/reset_sync_reg\[[01]\]}]
if {[llength $reset_cells]!=2} {error "expected two mailbox reset stages"}
foreach c $reset_cells {if {![get_property ASYNC_REG $c]} {error "reset stage lacks ASYNC_REG"}}
set reset_pins [get_pins -of_objects $reset_cells -filter {REF_PIN_NAME == PRE}]
if {[llength $reset_pins]!=2} {error "expected two mailbox reset preset pins"}
set_false_path -to $reset_pins
puts "NES_USB_TARGETED_CDC_BOUND request=[llength $req_src]/[llength $req_dst] response=[llength $rsp_src]/[llength $rsp_dst] reset=[llength $reset_pins]"
