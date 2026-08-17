# Timing constraint for the top-level input clock.
# 50 ns period = 20 MHz, a conservative target for this educational
# single-cycle CPU on the selected Cyclone II device.
# Femiel JM T - 14S22002
create_clock -name clk -period 50.000 [get_ports {clk}]
