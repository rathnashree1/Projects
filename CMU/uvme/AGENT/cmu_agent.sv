class cmu_agent extends uvm_agent;
   `uvm_component_utils(cmu_agent) // factory registration
 
   cmu_sequencer 	sequencer_inst;
   cmu_driver    	driver_inst;
   cmu_monitor  	monitor_inst;
 
   
   
   function new (string name, uvm_component parent);
     super.new(name, parent);
   endfunction
 
   function void build_phase(uvm_phase phase);
     super.build_phase(phase);
     sequencer_inst = cmu_sequencer::type_id::create("sequencer_inst", this);
     driver_inst    = cmu_driver::type_id::create("driver_inst", this);
     monitor_inst   = cmu_monitor::type_id::create("monitor_inst", this);
   endfunction
 
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		driver_inst.seq_item_port.connect(sequencer_inst.seq_item_export);
	endfunction
endclass

