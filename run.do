vlog tb.v
#vsim tb +test_name=FULL
#vsim tb +test_name=EMPTY
vsim tb +test_name=OVER_FLOW
#vsim tb +test_name=UNDER_FLOW
#vsim tb +test_name=CONCURRENT
add wave -position insertpoint sim:/tb/dut/*
run -all
