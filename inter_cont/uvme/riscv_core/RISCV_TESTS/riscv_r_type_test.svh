class riscv_r_type_test extends riscv_base_test;

  `uvm_component_utils(riscv_r_type_test)

  extern function new(string name="riscv_r_type_test",uvm_component parent=null);
  extern function void build_phase(uvm_phase phase);
  extern task pre_reset_phase(uvm_phase phase);
  extern function void phase_ready_to_end(uvm_phase phase);
  
endclass : riscv_r_type_test

function riscv_r_type_test::new(string name="riscv_r_type_test",uvm_component parent=null);
  super.new(name,parent);
endfunction : new

function void riscv_r_type_test::build_phase(uvm_phase phase);
  super.build_phase(phase);
endfunction : build_phase

task riscv_r_type_test::pre_reset_phase(uvm_phase phase);
  phase.raise_objection(this);
  instr_gen.instr_count = r_config.no_of_instructions;
  instr_gen.r_type_instr_gen();
  phase.drop_objection(this);  
endtask : pre_reset_phase

function void riscv_r_type_test::phase_ready_to_end(uvm_phase phase);
   super.phase_ready_to_end(phase);
    if(phase.get_imp() == uvm_shutdown_phase::get()) begin
     if (run_count < 1 ) begin
      phase.jump(uvm_pre_reset_phase::get());
    end
   end 
endfunction
