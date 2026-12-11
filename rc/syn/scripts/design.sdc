set sdc_version 1.4

# find more info about constraints using the reference manuals for genus in help menu, online blogs to learn more about them if interested

# the following constraint is required for timing calculations w.r.t. a known periodic signal which we call clocks
# create_clock -period 1.4 -waveform {0 0.75 } [get_ports {clk}]
create_clock -period 25 -waveform {0 0.75 } [get_ports {wb_clk_i}]
# create_clock -period 1.42 -waveform {0 0.75 } [get_ports {clk}]
# create_clock -period 1.43 -waveform {0 0.75 } [get_ports {clk}]
# create_clock -period 1.46 -waveform {0 0.75 } [get_ports {clk}]
# create_clock -period 1.5 -waveform {0 0.75 } [get_ports {clk}]
# create_clock -period 1.53 -waveform {0 0.75 } [get_ports {clk}]
# create_clock -period 1.56 -waveform {0 0.75 } [get_ports {clk}]
# create_clock -period 1.6 -waveform {0 0.75 } [get_ports {clk}]

# the port name should be matching with your design's port naming
# set_input_delay 0.001 -max -clock "clk" [get_ports {i_a0}]
# set_input_delay 0.001 -max -clock "clk" [get_ports {i_b0}]
# set_input_delay 0.001 -max -clock "clk" [get_ports {i_a1}]
# set_input_delay 0.001 -max -clock "clk" [get_ports {i_b1}]

# this constraint makes the tool not use all particular standard cells whose naming begins with string "FA1D"
# dc::set_dont_use FA1D*

# this constraint is to insert special cells along with flipflop to enable clock gating which is useful in saving dynamic power
set_attribute lp_insert_clock_gating true
