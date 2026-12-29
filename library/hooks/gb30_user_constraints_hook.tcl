# Implementation hook for the isolated 1080p30 diagnostic run only.
# The user requested false paths for resets and synchronized CDC controls.
# Mailbox data remains bounded; never add broad asynchronous clock groups.
# This hook does not establish reset safety, AXI retirement, or board readiness.

source [file join [file dirname [info script]] gb_reset_false_paths_experiment.tcl]
source [file join [file dirname [info script]] gb_mailbox_cdc_experiment.tcl]
source [file join [file dirname [info script]] gb_cdc3_pin_pairs_experiment.tcl]
gb_mailbox_cdc_experiment core_inst/mailbox/mailbox
gb_mailbox_cdc_experiment gb_mm2s_mailbox/inst/mb
gb_cdc3_pin_pairs_experiment
gb_reset_false_paths_experiment
set out [pwd]
report_exceptions -coverage -file $out/gb30_user_hook_coverage.rpt
report_exceptions -ignored -file $out/gb30_user_hook_ignored.rpt
puts "GB30_USER_CONSTRAINTS_APPLIED_FOR_DIAGNOSTIC_ONLY"

