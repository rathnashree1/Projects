database -open wave -shm
probe -create test_top -database wave -depth all -all -shm -database wave

#deposit test_top.DUT.zpc_top_inst.zilla_instruction_buffer_inst.@{\w_next_state_reg[0] }.Q = 'b0 -relative
#deposit test_top.DUT.zpc_top_inst.zilla_instruction_buffer_inst.@{\w_next_state_reg[1] }.Q = 'b0 -relative
#deposit test_top.DUT.zpc_top_inst.zilla_instruction_buffer_inst.@{\w_next_state_reg[2] }.Q = 'b0 -relative
run
