# Diagnostic constraints for the NES experiment's PS/MM2S mailbox only.
# Its payload is held stable during the req/ack handshake. 6.9 ns is below
# the fastest 7 ns period; board and reset safety require independent proof.
# Do not group the two PS clocks asynchronously: that would override the
# bundled-data timing bounds and hide unrelated crossings.

source [file join [file dirname [info script]] gb_mailbox_cdc_experiment.tcl]
source [file join [file dirname [info script]] gb_reset_false_paths_experiment.tcl]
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
gb_reset_false_paths_experiment
puts "NES_MM2S_CDC_BOUND request=[llength $req_src]/[llength $req_dst] response=[llength $rsp_src]/[llength $rsp_dst]"
