package pkg;
  import uvm_pkg::*;        
  `include "uvm_macros.svh"
         
  // agent
   `include "cmu_seq_item.sv"
   `include "cmu_sequencer.sv"
   `include "cmu_driver.sv"
   `include "cmu_monitor.sv"
   `include "cmu_agent.sv" 
  // Environment files: scoreboard, coverage, env
   //`include "../uvme/ENV/cmu_coverage.sv"
  // `include "../uvme/ENV/cmu_scoreboard.sv"
   `include "cmu_env.sv"
  // Sequence files
   `include "cmu_sequence.sv"
  // Tests
  `include "base_test.sv"

endpackage
   
