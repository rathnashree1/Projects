package pkg;
  import uvm_pkg::*;        
  `include "uvm_macros.svh"
         
  // agent
   `include "../uvme/AGENT/cmu_seq_item.sv"
   `include "../uvme/AGENT/cmu_sequencer.sv"
   `include "../uvme/AGENT/cmu_driver.sv"
   `include "../uvme/AGENT/cmu_monitor.sv"
   `include "../uvme/AGENT/cmu_agent.sv" 
  // Environment files: scoreboard, coverage, env
   //`include "../uvme/ENV/cmu_coverage.sv"
  // `include "../uvme/ENV/cmu_scoreboard.sv"
   `include "../uvme/ENV/cmu_env.sv"
  // Sequence files
   `include "../uvme/SEQUENCE/cmu_sequence.sv"
  // Tests
  `include "../uvme/TEST/base_test.sv"
   endpackage
