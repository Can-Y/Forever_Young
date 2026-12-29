# Experimental bundled button snapshot; source is held until toggle ack.
# 5 ns is an exploratory limit and requires post-route coverage/skew review.
set btn_src [get_cells -hier -quiet -regexp {^design_1_i/snes_full_candidate/inst/core/buttons/snapshot_reg\[[0-9]+\]$}]
set btn_dst [get_cells -hier -quiet -regexp {^design_1_i/snes_full_candidate/inst/core/buttons/m_buttons_p[12]_reg\[[0-9]+\]$}]
set_max_delay -datapath_only 5.000 -from $btn_src -to $btn_dst
set_bus_skew 5.000 -from $btn_src -to $btn_dst
