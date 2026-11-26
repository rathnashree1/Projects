class riscv_operation_test extends riscv_base_test;
  
  `uvm_component_utils(riscv_operation_test)
  
  extern function new(string name="riscv_operation_test",uvm_component parent=null);
  extern task pre_reset_phase(uvm_phase phase);
  extern function void phase_ready_to_end(uvm_phase phase);

endclass : riscv_operation_test

function riscv_operation_test::new(string name="riscv_operation_test",uvm_component parent=null);
  super.new(name,parent);
endfunction : new

task riscv_operation_test::pre_reset_phase(uvm_phase phase);
  phase.raise_objection(this);
  instr_gen.instr_count = r_config.no_of_instructions;
  instr_gen.instr_oper = r_config.operation_type;
  instr_gen.oper_gen();
  phase.drop_objection(this);  
endtask : pre_reset_phase

function void riscv_operation_test::phase_ready_to_end(uvm_phase phase);
  super.phase_ready_to_end(phase);
  if(phase.get_imp() == uvm_shutdown_phase::get())
  begin
    if (run_count < 1)
     phase.jump(uvm_pre_reset_phase::get());
  end 
endfunction


