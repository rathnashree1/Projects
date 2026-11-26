class cmu_monitor extends uvm_monitor;
  `uvm_component_utils(cmu_monitor)
 
  virtual cmu_interface interface_inst; // for sampling DUT data
  
          cmu_seq_item seq_item_con1; // transaction to scoreboard and coverage
  
          uvm_analysis_port #(cmu_seq_item) port_con1; // TLM ports
  
 
  function new (string name, uvm_component parent);
    super.new(name, parent);
  endfunction
 
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    port_con1     = new("port_con1",this); 	
    uvm_config_db#(virtual cmu_interface)::get(this,"*","virtual_interface_db",interface_inst);	 
  endfunction
 
  virtual task run_phase(uvm_phase phase);

    // ----process 1-------------------------
    begin
      forever
      begin
        seq_item_con1 = cmu_seq_item::type_id::create("seq_item_con1");
		
		
        @(posedge interface_inst.source_clock_in1); // sampling of data should always be at posedge of clock
			
		 //seq_item = interface of all signals 
        

        port_con1.write(seq_item_con1);
     
		
      end
    end
	      
  endtask
 
endclass
