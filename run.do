#compilatn
vlog top.v
#elboratn
vsim -novopt -suppress 12110 top
#adding wave
add wave -position insertpoint sim:/top/dut/*
#simulatn
run -all
