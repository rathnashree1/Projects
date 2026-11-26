/***********************************************************

File name   : riscv_agent.svh
Description : agent class 

***********************************************************/

class riscv_agent extends uvm_agent;

  `uvm_component_utils(riscv_agent)

  riscv_monitor  mon;
  riscv_driver  drv;

  extern function new(string name="riscv_agent",uvm_component parent=null);
  extern function void build_phase(uvm_phase phase);

endclass : riscv_agent

function riscv_agent::new(string name="riscv_agent",uvm_component parent=null);
  super.new(name,parent);
endfunction : new

function void riscv_agent::build_phase(uvm_phase phase);
  super.build_phase(phase);
  mon = riscv_monitor::type_id::create("mon",this);
  drv = riscv_driver::type_id::create("drv",this);
endfunction : build_phase

