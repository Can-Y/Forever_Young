proc flag24 {msg} {
 global dir24 key24
 set fp [open $dir24/events.log a]
 puts $fp "[clock format [clock seconds] -format {%Y-%m-%dT%H:%M:%S}] $key24 $msg"
 close $fp
 puts "PROGRESS24 $key24 $msg"
}
proc slack24 {} {
 set ret {}
 foreach d {max min} {
  set p [get_timing_paths -delay_type $d -max_paths 1]
  if {![llength $p]} {error "no $d paths"}
  set n [get_property SLACK $p]
  if {![string is double -strict $n]} {error "invalid slack"}
  lappend ret $n
 }
 return $ret
}
proc signoff24 {} {
 global dir24 key24
 set draw [get_cells -quiet -hier -filter {NAME =~ */tv24_draw/* && IS_PRIMITIVE == 1}]
 set ctrl [get_cells -quiet -hier -filter {NAME =~ */tv24_ctl/* && IS_PRIMITIVE == 1}]
 set cdc [get_cells -quiet -hier -filter {NAME =~ */tv24_cdc/* && IS_PRIMITIVE == 1}]
 flag24 "OSD [llength $ctrl] [llength $cdc] [llength $draw]"
 if {![llength $ctrl] || ![llength $cdc] || ![llength $draw]} {error "missing hardware OSD hierarchy"}
 lassign [slack24] w h
 flag24 "ROUTED setup=$w hold=$h"
 foreach directive {AggressiveExplore Explore} {
  if {$w>=0 && $h>=0} break
  write_checkpoint -force $dir24/previous.dcp
  if {$h<0} {set directive AggressiveHoldFix}
  flag24 "PHYS $directive"
  phys_opt_design -directive $directive
  lassign [slack24] wn hn
  flag24 "POST_PHYS setup=$wn hold=$hn"
  if {min($wn,$hn)<min($w,$h)} {
   close_design
   open_checkpoint $dir24/previous.dcp
  } else {set w $wn;set h $hn}
 }
 write_checkpoint -force $dir24/routed.dcp
 report_timing_summary -delay_type min_max -report_unconstrained -max_paths 10 -file $dir24/timing.rpt
 report_utilization -file $dir24/util.rpt
 report_route_status -file $dir24/route.rpt
 report_cdc -details -file $dir24/cdc.rpt
 report_methodology -file $dir24/methodology.rpt
 report_drc -file $dir24/drc.rpt
 report_clock_interaction -file $dir24/clocks.rpt
 if {$w<0 || $h<0} {error "timing unsuccessful $w $h"}
 set fp [open $dir24/route.rpt];set route [read $fp];close $fp
 if {![regexp {nets with routing errors[. ]+:[ ]+0[ ]*:} $route]} {error "inspect route.rpt"}
 if {[llength [get_drc_violations -quiet -filter {SEVERITY == Error}]]} {error "DRC error"}
 set_property BITSTREAM.CONFIG.USR_ACCESS TIMESTAMP [current_design]
 set_property BITSTREAM.GENERAL.COMPRESS FALSE [current_design]
 flag24 BITGEN
 write_bitstream -force $dir24/$key24.bit
 if {![file exists $dir24/$key24.bit] || [file size $dir24/$key24.bit]<4045564} {error "bitstream missing"}
 set fp [open $dir24/success.tsv w]
 puts $fp "$key24\t$w\t$h\t[file size $dir24/$key24.bit]"
 close $fp
 flag24 "BIT_READY setup=$w hold=$h"
}
