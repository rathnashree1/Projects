class riscv_base_test extends uvm_test;
  
  `uvm_component_utils(riscv_base_test)

  riscv_environment    env;
//  cov_env     c_env;

 // memory  r_config = new;
  riscv_config         r_config;
  riscv_instr_gen      instr_gen;
  riscv_ref_alu        ref_model;
  
  virtual riscv_interface  w_vif;
  int unsigned  fin; 
  static int unsigned run_count = 0;
  
  extern function new(string name="riscv_base_test",uvm_component parent=null);
  extern function void build_phase(uvm_phase phase);
  extern task reset_phase(uvm_phase phase);
  extern task main_phase(uvm_phase phase);
  extern virtual function void register_write();
  extern virtual function void instr_write();

endclass : riscv_base_test

function riscv_base_test::new(string name="riscv_base_test",uvm_component parent=null);
  super.new(name,parent);
endfunction : new

function void riscv_base_test::build_phase(uvm_phase phase);
  super.build_phase(phase);
  env       = riscv_environment::type_id::create("env",this);
//  c_env       = cov_env::type_id::create("c_env",this);
  instr_gen = riscv_instr_gen::type_id::create("instr_gen",this);
  r_config  = riscv_config::type_id::create("r_config");
  ref_model = riscv_ref_alu::type_id::create("ref_model",this);
  assert(r_config.randomize());
  uvm_config_db#(riscv_config)::set(null,"uvm_test_top.env","CONFIGURATION",r_config);
  if(!uvm_config_db #(virtual riscv_interface) ::get(this,"","riscv_intf",w_vif))
    `uvm_fatal("FATAL","not able to get interface for wr agent")
endfunction : build_phase

task riscv_base_test::reset_phase(uvm_phase phase);
  phase.raise_objection(this);
  @(negedge env.r_agent.drv.vif.riscv_rst);
  instr_write();
  register_write();
  phase.drop_objection(this);
endtask : reset_phase

task riscv_base_test::main_phase(uvm_phase phase);
  phase.raise_objection(this);
  wait(r_config.instructions_executed_count==r_config.no_of_instructions);
  run_count++;
  phase.drop_objection(this);
endtask : main_phase

function void riscv_base_test::instr_write();
  begin
    foreach (instr_gen.instr_array[i])
    begin
      {r_config.instr_memory[((i*4)+3)+`INST_MEM_START_ADDR_D],r_config.instr_memory[((i*4)+2)+`INST_MEM_START_ADDR_D],r_config.instr_memory[((i*4)+1)+`INST_MEM_START_ADDR_D],r_config.instr_memory[(i*4)+`INST_MEM_START_ADDR_D]} = instr_gen.instr_array[i];
    end
    foreach(r_config.instr_memory[i])
    begin
     //Dheeru w_vif.instr_mem[i] = r_config.instr_memory[i];
      ref_model.memory[i] = r_config.instr_memory[i];
    end
    fin=$fopen("input_instruction.log","w");
    foreach (instr_gen.instr_array[i])
    begin
      $fdisplay(fin,"%h",instr_gen.instr_array[i]);
    end
    $fclose(fin);
  end
endfunction : instr_write

function void riscv_base_test::register_write();
  begin
    foreach (r_config.reg_memory[i])
    begin
      w_vif.regfile[i] = r_config.reg_memory[i];
      ref_model.reg_memory[i] = r_config.reg_memory[i];
    end
foreach(r_config.data_memory[i])
    begin
      r_config.data_memory[i] = r_config.data_memory[i];
      ref_model.memory[i] = r_config.data_memory[i]; 
    end
end
endfunction : register_write

