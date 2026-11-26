class riscv_hexfile_test extends riscv_base_test;
  
  `uvm_component_utils(riscv_hexfile_test)
  
  mailbox_env m_env;
  
  extern function new(string name="riscv_hexfile_test",uvm_component parent=null);
  extern task pre_reset_phase(uvm_phase phase);
  extern task reset_phase(uvm_phase phase);
  extern function void register_write();
  extern function void instr_write();
  extern function void phase_ready_to_end(uvm_phase phase);

endclass : riscv_hexfile_test

function riscv_hexfile_test::new(string name="riscv_hexfile_test",uvm_component parent=null);
  super.new(name,parent);
  m_env = mailbox_env::type_id::create("m_env",this);
endfunction : new

task riscv_hexfile_test::pre_reset_phase(uvm_phase phase);
  phase.raise_objection(this);
  $readmemh("instruction.hex",instr_gen.instr_array);
  $readmemh("mem_data.hex",r_config.data_array);
  r_config.no_of_instructions = instr_gen.instr_array.size();
  //`uvm_info("RISCV_HEXFILE_TEST",$sformatf("INSTRUCTION_ARRAY = %p",instr_gen.instr_array),UVM_NONE)
  `uvm_info("RISCV_HEXFILE_TEST",$sformatf("NO_OF_INSTRUCTIONS = %0d",r_config.no_of_instructions),UVM_NONE)
  instr_gen.branch_instr_gen();
  phase.drop_objection(this);  
endtask : pre_reset_phase

task riscv_hexfile_test::reset_phase(uvm_phase phase);
  phase.raise_objection(this);
  @(negedge env.r_agent.drv.vif.riscv_rst);
  instr_write();
  register_write();
  phase.drop_objection(this);
endtask : reset_phase

function void riscv_hexfile_test::instr_write();
  begin
    foreach (instr_gen.instr_array[i])
    begin
      {r_config.instr_memory[((i*4)+3)+`INST_MEM_START_ADDR_D],r_config.instr_memory[((i*4)+2)+`INST_MEM_START_ADDR_D],r_config.instr_memory[((i*4)+1)+`INST_MEM_START_ADDR_D],r_config.instr_memory[(i*4)+`INST_MEM_START_ADDR_D]} = instr_gen.instr_array[i];
     //`uvm_info("RISCV_HEXFILE_TEST",$sformatf("INSTRUCTION MEMORY = %p",r_config.instr_memory),UVM_NONE)
    end
    foreach(r_config.instr_memory[i])
    begin
     //Dheeru w_vif.instr_mem[i] = r_config.instr_memory[i];
      ref_model.memory[i] = r_config.instr_memory[i];
       // `uvm_info("RISCV_HEXFILE_TEST",$sformatf("REF_MODEL_MEMORY = %p",ref_model.memory),UVM_NONE)
    end
    fin=$fopen("input_instruction.log","w");
    foreach (instr_gen.instr_array[i])
    begin
      $fdisplay(fin,"%h",instr_gen.instr_array[i]);
    end
    $fclose(fin);
  end
endfunction : instr_write

function void riscv_hexfile_test::register_write();
  begin
    foreach (r_config.reg_memory[i])
    begin
      w_vif.regfile[i] = 0;//r_config.reg_memory[i];
      ref_model.reg_memory[i] = 0;// r_config.reg_memory[i];
    end
// reset memory to zero
foreach(r_config.data_memory[i])
    begin
      r_config.data_memory[i] = '0;
      ref_model.memory[i] = '0; 
    end

// load data-hex to data memory 

   foreach(r_config.data_array[i])
    begin
      {r_config.data_memory[((i*8)+`DATA_MEM_START_ADDR_H+7)],
       r_config.data_memory[((i*8)+`DATA_MEM_START_ADDR_H+6)],
       r_config.data_memory[((i*8)+`DATA_MEM_START_ADDR_H+5)],
       r_config.data_memory[((i*8)+`DATA_MEM_START_ADDR_H+4)],
       r_config.data_memory[((i*8)+`DATA_MEM_START_ADDR_H+3)],
       r_config.data_memory[((i*8)+`DATA_MEM_START_ADDR_H+2)],
       r_config.data_memory[((i*8)+`DATA_MEM_START_ADDR_H+1)],
       r_config.data_memory[(i*8)+`DATA_MEM_START_ADDR_H]} = r_config.data_array[i];

    end
   foreach(r_config.data_memory[i])
    begin
      ref_model.memory[i] = r_config.data_memory[i]; 
    end
end
endfunction : register_write


function void riscv_hexfile_test::phase_ready_to_end(uvm_phase phase);
  super.phase_ready_to_end(phase);
  if(phase.get_imp() == uvm_shutdown_phase::get())
  begin
    if (run_count < 1)
     phase.jump(uvm_pre_reset_phase::get());
  end 
endfunction


