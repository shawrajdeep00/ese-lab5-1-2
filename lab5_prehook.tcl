# Lab 5 gated SR latch intentionally contains a combinational feedback loop.
# Vivado blocks bitstream generation unless this DRC condition is acknowledged.
set loop_nets [get_nets -quiet {Q_OBUF Qbar_OBUF}]
if {[llength $loop_nets] == 0} {
    set loop_nets [get_nets -hierarchical -quiet *Q*_OBUF*]
}
set_property ALLOW_COMBINATORIAL_LOOPS TRUE $loop_nets
