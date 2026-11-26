class cmu_sequencer extends uvm_sequencer#(cmu_seq_item);
  `uvm_component_utils(cmu_sequencer) 

  function new(string name = "cmu_sequencer", uvm_component parent);
    super.new(name,parent);     
  endfunction 
  
endclass

