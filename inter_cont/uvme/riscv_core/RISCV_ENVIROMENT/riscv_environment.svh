/***********************************************************

File name   : riscv_environment.svh
Description : builds agent, scoreboard, coverage class  

***********************************************************/

class riscv_environment extends uvm_env;

  `uvm_component_utils(riscv_environment)

  riscv_agent r_agent;
  riscv_scoreboard sb;

  extern function new(string name="riscv_environment",uvm_component parent=null);
  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);

endclass : riscv_environment

function riscv_environment::new(string name="riscv_environment",uvm_component parent=null);
  super.new(name,parent);
endfunction : new

function void riscv_environment::build_phase(uvm_phase phase);
  super.build_phase(phase);	
  r_agent = riscv_agent::type_id::create("r_agent",this);
  sb = riscv_scoreboard::type_id::create("sb",this);

endfunction : build_phase
 
function void riscv_environment::connect_phase(uvm_phase phase);
 
  r_agent.mon.probe_pc_port.connect(sb.probe_pc_export);
  r_agent.mon.probe_instr_port.connect(sb.probe_instr_export);
  r_agent.mon.alu_out_port.connect(sb.alu_out_export);
  r_agent.mon.probe_reg_port.connect(sb.probe_reg_export);
  r_agent.mon.probe_mem_port.connect(sb.probe_mem_export);
  r_agent.mon.probe_csr_port.connect(sb.probe_csr_export);
  r_agent.mon.probe_interrupt_port.connect(sb.probe_interrupt_export);
  r_agent.mon.probe_zic_port.connect(sb.probe_zic_export);
endfunction : connect_phase 
   
