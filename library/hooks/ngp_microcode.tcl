# Vivado executes the pre-synthesis hook in the individual run directory.
file copy -force [file join [file dirname [info script]] .. data common 900h.uc] [pwd]
