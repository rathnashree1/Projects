/***********************************************************

File name   : riscv_pkg.svh
Description : all enviroment files included here

***********************************************************/


package riscv_pkg;
 
 import uvm_pkg::*;
  `include "uvm_macros.svh"
  `include "RISCV_TOP/riscv_opcode.svh"
  `include "RISCV_TOP/riscv_txn.svh"
  `include "RISCV_TOP/riscv_config.svh"
  `include "RISCV_TOP/riscv_instr_gen.svh"
  `include "RISCV_ENVIROMENT/riscv_ref_alu.svh"
   
  `include "RISCV_AGENT/riscv_driver.svh"
  `include "RISCV_AGENT/riscv_monitor.svh"
  `include "RISCV_AGENT/riscv_agent.svh"

  `include "RISCV_ENVIROMENT/riscv_scoreboard.svh"
  `include "RISCV_ENVIROMENT/riscv_environment.svh"

endpackage
