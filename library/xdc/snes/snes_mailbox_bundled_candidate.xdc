# Isolated experiment: response-capture mailbox, two physical instances only.
# 5 ns is a conservative exploratory bound, not a signed-off CDC budget.
# Single-bit handshake first stages are separately excepted by the CDC XDC.
set sm_req_src [get_cells -hier -quiet -regexp {^design_1_i/snes_full_candidate/inst/core/mb/request_(seq|opcode|addr|data|strb)_reg\[[0-9]+\]$}]
set sm_req_dst [get_cells -hier -quiet -regexp {^design_1_i/snes_full_candidate/inst/core/mb/d_cmd_(seq|opcode|addr|data|strb)_reg\[[0-9]+\]$}]
set sm_rsp_src [get_cells -hier -quiet -regexp {^design_1_i/snes_full_candidate/inst/core/mb/response_(seq|code|data)_reg\[[0-9]+\]$}]
set sm_rsp_dst [get_cells -hier -quiet -regexp {^design_1_i/snes_full_candidate/inst/core/mb/captured_(seq|code|data)_reg\[[0-9]+\]$}]
set mm_req_src [get_cells -hier -quiet -regexp {^design_1_i/snes_mm2s_mailbox/inst/mb/request_(seq|opcode|addr|data|strb)_reg\[[0-9]+\]$}]
set mm_req_dst [get_cells -hier -quiet -regexp {^design_1_i/snes_mm2s_mailbox/inst/mb/d_cmd_(seq|opcode|addr|data|strb)_reg\[[0-9]+\]$}]
set mm_rsp_src [get_cells -hier -quiet -regexp {^design_1_i/snes_mm2s_mailbox/inst/mb/response_(seq|code|data)_reg\[[0-9]+\]$}]
set mm_rsp_dst [get_cells -hier -quiet -regexp {^design_1_i/snes_mm2s_mailbox/inst/mb/captured_(seq|code|data)_reg\[[0-9]+\]$}]
set_max_delay -datapath_only 5.000 -from $sm_req_src -to $sm_req_dst
set_bus_skew 5.000 -from $sm_req_src -to $sm_req_dst
set_max_delay -datapath_only 5.000 -from $sm_rsp_src -to $sm_rsp_dst
set_bus_skew 5.000 -from $sm_rsp_src -to $sm_rsp_dst
set_max_delay -datapath_only 5.000 -from $mm_req_src -to $mm_req_dst
set_bus_skew 5.000 -from $mm_req_src -to $mm_req_dst
set_max_delay -datapath_only 5.000 -from $mm_rsp_src -to $mm_rsp_dst
set_bus_skew 5.000 -from $mm_rsp_src -to $mm_rsp_dst
