class riscv_fwd_ld_branch_test extends riscv_base_test;
  
  `uvm_component_utils(riscv_fwd_ld_branch_test)
  
  extern function new(string name="riscv_fwd_ld_branch_test",uvm_component parent=null);
  extern task pre_reset_phase(uvm_phase phase);
  extern function void phase_ready_to_end(uvm_phase phase);

endclass : riscv_fwd_ld_branch_test

function riscv_fwd_ld_branch_test::new(string name="riscv_fwd_ld_branch_test",uvm_component parent=null);
  super.new(name,parent);
endfunction : new

task riscv_fwd_ld_branch_test::pre_reset_phase(uvm_phase phase);
  phase.raise_objection(this);
  instr_gen.instr_count = r_config.no_of_instructions;
  instr_gen.fwd_load_branch_instr_gen();
  instr_gen.nop_instr();
  phase.drop_objection(this);  
endtask : pre_reset_phase

function void riscv_fwd_ld_branch_test::phase_ready_to_end(uvm_phase phase);
  super.phase_ready_to_end(phase);
  if(phase.get_imp() == uvm_shutdown_phase::get())
  begin
    if (run_count < 1)
     phase.jump(uvm_pre_reset_phase::get());
  end 
endfunction


