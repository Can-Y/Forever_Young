# Called by build.py after checking the local input manifest.
set_param general.maxThreads 4
set root [file dirname [file dirname [file normalize [info script]]]]
proc rtl {path args} { lappend ::sources [list $path $args] }
proc design_bd {path args} { set ::block $path }
proc constraint {path args} { lappend ::constraints [list $path $args] }
proc hook {step path} { option $step.tcl.pre [file join $::root $path] }
proc option {key value} { dict set ::settings $key $value }
proc exclude_xdc {name property} { lappend ::exclusions [list $name $property] }

proc input_path {rel} {
    set local [file join $::root $rel]
    if {[file isfile $local]} { return $local }
    if {![info exists ::env(AX7020_INPUTS)]} { error "Use build.py with --inputs DIR" }
    return [file join $::env(AX7020_INPUTS) $rel]
}
proc add_inputs {fileset entries} {
    set paths {}
    foreach entry $entries {
        set name [input_path [lindex $entry 0]]
        if {![file isfile $name]} { error "Missing input $name" }
        lappend paths $name
    }
    add_files -norecurse -fileset $fileset $paths
    foreach path $paths entry $entries {
        set attrs [lindex $entry 1]
        if {[llength $attrs]} { set_property -dict $attrs [get_files -of_objects [get_filesets $fileset] $path] }
    }
}
proc rebuild {core stage jobs} {
    global root sources constraints block exclusions settings
    set sources {}; set constraints {}; set exclusions {}; set settings {}
    if {![regexp {^[a-z0-9]+$} $core]} { error "Invalid core" }
    set manifest [file join $root projects $core system_project.tcl]
    if {![file isfile $manifest]} { error "Unknown core $core" }
    source $manifest
    set target [file join [pwd] $core]
    if {[file exists $target]} { error "$target exists. Choose a fresh output directory." }
    create_project $core $target -part xc7z020clg400-2
    set_property XPM_LIBRARIES {XPM_CDC XPM_FIFO XPM_MEMORY} [current_project]
    # Include the selected board-specific DRP inside the packaged clock IP.
    # A separate project source can be auto-disabled during IP elaboration.
    if {[info exists drp]} {
        set ipdir [file join $target user_ip]
        file copy [file join $root $repo] $ipdir
        file copy -force [input_path $drp] [file join $ipdir ip axi_dynclk_v1_0 src mmcme2_drp.v]
        set_property ip_repo_paths [list $ipdir] [current_project]
    }
    update_ip_catalog
    if {[info exists defines]} { set_property verilog_define $defines [get_filesets sources_1] }
    add_inputs sources_1 $sources
    set_property top $top [get_filesets sources_1]
    # Keep regenerated XCI and output products under the build directory.
    import_files -norecurse [file join $root $block]
    set bd [get_files *.bd]
    open_bd_design $bd
    if {$core eq "snes"} {
        # design_1 is present only for IP generation. The real owner and
        # reset adapter are wired explicitly by v9_bd.v. Ensure propagation
        # preserves the two active-low inputs of the accepted reset IP.
        set ext [get_bd_pins snes_fast_reset/ext_reset_in]
        disconnect_bd_net [get_bd_nets -of_objects $ext] $ext
        connect_bd_net [get_bd_pins processing_system7_0/FCLK_RESET0_N] $ext
        set_property CONFIG.C_AUX_RESET_HIGH 0 [get_bd_cells snes_fast_reset]
        foreach name {frozen stopped display_safe core_idle video_idle control_idle cart_drained cap_seen cap_frame cap_abort cap_active cap_fault core_fault platform_fault ack_rejected} {
            set pin [get_bd_pins snes_ps_owner/$name]
            if {![llength [get_bd_nets -quiet -of_objects $pin]]} {
                connect_bd_net [get_bd_pins cart_ddr_zero/dout] $pin
            }
        }
        # The three module refs use local reset (SHARED_SRC_RESET=0).
        # Make Vivado's implicit tie-off explicit after regenerating the refs.
        foreach cell {snes_cap_clock_watch snes_hp1_clock_watch snes_clock_fault_cdc} {
            set pin [get_bd_pins $cell/source_reset_shared]
            if {![llength [get_bd_nets -quiet -of_objects $pin]]} {
                connect_bd_net [get_bd_pins cart_ddr_zero/dout] $pin
            }
        }
    }
    if {$core ni {neogeo gb gbc gba ngp ngpc ws}} {
        # Preserve the accepted horizontal offsets. Fresh 720p preset
        # propagation otherwise changes these eight fields to 1280.
        set_property -dict {
            CONFIG.VIDEO_MODE Custom
            CONFIG.GEN_HACTIVE_SIZE 1280 CONFIG.GEN_VACTIVE_SIZE 720
            CONFIG.GEN_HFRAME_SIZE 1650 CONFIG.GEN_HSYNC_START 1390 CONFIG.GEN_HSYNC_END 1430
            CONFIG.GEN_F0_VFRAME_SIZE 750 CONFIG.GEN_F1_VFRAME_SIZE 750
            CONFIG.GEN_F0_VSYNC_VSTART 724 CONFIG.GEN_F0_VSYNC_VEND 729
            CONFIG.GEN_F1_VSYNC_VSTART 724 CONFIG.GEN_F1_VSYNC_VEND 729
            CONFIG.GEN_F0_VBLANK_HSTART 640 CONFIG.GEN_F0_VBLANK_HEND 640
            CONFIG.GEN_F1_VBLANK_HSTART 640 CONFIG.GEN_F1_VBLANK_HEND 640
            CONFIG.GEN_F0_VSYNC_HSTART 640 CONFIG.GEN_F0_VSYNC_HEND 695
            CONFIG.GEN_F1_VSYNC_HSTART 695 CONFIG.GEN_F1_VSYNC_HEND 695
        } [get_bd_cells v_tc_0]
    }
    validate_bd_design
    if {$core eq "snes"} {
        foreach name {C_EXT_RESET_HIGH C_AUX_RESET_HIGH} {
            if {[get_property CONFIG.$name [get_bd_cells snes_fast_reset]] ne "0"} {
                error "SNES reset polarity changed during BD validation: $name"
            }
        }
    }
    save_bd_design
    add_inputs constrs_1 $constraints
    set_property top $top [get_filesets sources_1]
    update_compile_order -fileset sources_1
    if {[get_property TOP [get_filesets sources_1]] ne $top} {error "Top changed for $core"}
    set hook_files {}
    foreach {key value} $settings {
        if {[string match *.tcl.pre $key] && $value ni $hook_files} {
            add_files -fileset utils_1 -norecurse $value
            lappend hook_files $value
        }
        set run [expr {[string match synth_design.* $key] ? "synth_1" : "impl_1"}]
        set_property STEPS.$key $value [get_runs $run]
    }
    set_property synth_checkpoint_mode None [get_files $bd]
    generate_target synthesis [get_files $bd]
    foreach pair $exclusions {
        lassign $pair name property
        set matched [get_files -quiet -all */$name]
        if {[llength $matched]} {
            set_property $property false $matched
        } else {
            puts "WARNING: $core has no generated $name"
        }
    }
    update_compile_order -fileset sources_1
    set fh [open [file join $target inputs.txt] w]
    puts $fh [join [get_files -compile_order sources -used_in synthesis] "\n"]
    close $fh
    puts "PROJECT_READY $core $top [llength $sources] RTL/data files"
    if {$stage eq "rtl"} {
        # Direct RTL elaboration does not execute the synth_1 pre-hook.
        if {$core in {ngp ngpc}} {
            file copy -force [file join $root library data common 900h.uc] $target
            cd $target
        }
        synth_design -rtl -rtl_skip_constraints -rtl_skip_mlo -rtl_skip_ip -top $top -part xc7z020clg400-2
        cd [file dirname $target]
        puts "RTL_READY $core"
        close_design
    }
    if {$stage eq "synth"} {
        launch_runs synth_1 -jobs $jobs
        wait_on_run synth_1
        if {![string match {synth_design Complete*} [get_property STATUS [get_runs synth_1]]]} { error "Synthesis failed" }
    }
    if {$stage eq "bit"} {
        global dir24 key24
        set dir24 $target
        set key24 [string toupper $core]
        cd $target
        set_param general.maxThreads $jobs
        set opts {}
        if {$core eq "psx"} {set opts {-directive AreaOptimized_high}}
        if {[dict exists $settings synth_design.tcl.pre]} {source [dict get $settings synth_design.tcl.pre]}
        synth_design -top $top -part xc7z020clg400-2 {*}$opts
        if {[dict exists $settings opt_design.tcl.pre]} {source [dict get $settings opt_design.tcl.pre]}
        if {$core eq "psx"} {opt_design -directive ExploreArea} else {opt_design}
        set boxes [get_cells -quiet -hier -filter {IS_BLACKBOX == 1}]
        if {[llength $boxes]} {error "Unresolved modules after opt_design: $boxes"}
        place_design -directive Explore
        phys_opt_design -directive Explore
        route_design -directive Explore
        source [file join $root scripts rom_enable.tcl]
        source [file join $root scripts signoff.tcl]
        fix_rom24
        signoff24
        cd [file dirname $target]
    }
    close_project
    puts "BUILD_OK $core $stage"
}
lassign $argv core stage jobs
if {$stage eq ""} {set stage project}
if {$jobs eq ""} {set jobs 2}
if {$stage ni {project rtl synth bit} || ![string is integer -strict $jobs] || $jobs < 1} {error "Expected CORE project|rtl|synth|bit JOBS"}
if {[version -short] ne "2025.2"} {error "Use Vivado 2025.2 with Zynq-7000 device support"}
rebuild $core $stage $jobs
