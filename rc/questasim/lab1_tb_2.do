onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /lab1_tb/clk
add wave -noupdate /lab1_tb/i_rst_n
add wave -noupdate /lab1_tb/i_sel
add wave -noupdate -radix decimal /lab1_tb/i_a0
vsim -voptargs=+acc work.lab1_tb

onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /lab1_tb/clk
add wave -noupdate /lab1_tb/i_rst_n
add wave -noupdate -radix decimal lab1_tb/i_sel
add wave -noupdate -radix decimal lab1_tb/i_a0
add wave -noupdate -radix decimal lab1_tb/i_a1
add wave -noupdate -radix decimal lab1_tb/i_b0
add wave -noupdate -radix decimal lab1_tb/i_b1
add wave -noupdate lab1_tb/o_result
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 0
configure wave -namecolwidth 104
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits us
update
WaveRestoreZoom {0 ps} {950 ps}
add wave -noupdate -radix decimal /lab1_tb/i_a1
add wave -noupdate -radix decimal /lab1_tb/i_b0
add wave -noupdate -radix decimal /lab1_tb/i_b1
add wave -noupdate -radix decimal /lab1_tb/o_result
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {264210 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 104
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits us
update
WaveRestoreZoom {0 ps} {278250 ps}

run -all
