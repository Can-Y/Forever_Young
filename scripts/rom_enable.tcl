# Physical optimization sometimes adds asynchronous enable gating to a
# completely unconditional, read-only glyph pipeline. Restore only that
# pipeline's enables. Never touch a writable RAM or any clock / constraints.
proc fix_rom24 {} {
    set rom [get_cells -quiet -hier -filter {NAME =~ */tv24_draw/* && REF_NAME == RAMB18E1}]
    if {![llength $rom]} {puts NO_BRAM_OSD;return 0}
    if {[llength $rom]!=1 || [get_property RAM_MODE $rom] ne "TDP" || [get_property READ_WIDTH_A $rom]!=18 || [get_property READ_WIDTH_B $rom]!=18} {error "inspect glyph implementation"}
    set writes [get_pins -of_objects $rom -filter {REF_PIN_NAME =~ WE*}]
    if {[llength $writes]!=6} {error "missing ROM pins"}
    foreach p [get_pins -of_objects $rom -filter {REF_PIN_NAME =~ WE* || REF_PIN_NAME =~ RST*}] {
        if {[get_property TYPE [get_nets -of_objects $p]] ne "GROUND"} {error "ROM safety $p"}
    }
    set one [get_nets -of_objects [get_pins -of_objects $rom] -filter {TYPE == POWER}]
    if {[llength $one]!=1} {error "ambiguous logic one"}
    set changes {}
    foreach p [get_pins -of_objects $rom -filter {REF_PIN_NAME =~ EN* || REF_PIN_NAME =~ REGCE*}] {
        set net [get_nets -of_objects $p]
        if {[get_property TYPE $net] eq "POWER"} continue
        if {![string match "*_cooolgate_en_sig_*" $net]} {error "not generated power gating $net"}
        set used [get_pins -of_objects $net -filter {DIRECTION == IN}]
        if {[llength $used]!=1 || [lindex $used 0] ne $p} {error "shared enable $p"}
        lappend changes [list $net $p]
    }
    if {![llength $changes]} {puts OSD_ROM_ALREADY_STATIC;return 0}
    foreach change $changes {
        lassign $change net p
        puts "OSD_ROM_DEGATE $net -> $p"
        route_design -unroute -nets $net
        disconnect_net -net $net -objects $p
        connect_net -net $one -objects $p
    }
    route_design -preserve
    foreach p [get_pins -of_objects $rom -filter {REF_PIN_NAME =~ EN* || REF_PIN_NAME =~ REGCE*}] {
        if {[get_property TYPE [get_nets -of_objects $p]] ne "POWER"} {error "bad enable $p"}
    }
    return [llength $changes]
}
