class cmu_driver extends uvm_driver #(cmu_seq_item);
  `uvm_component_utils(cmu_driver)

  virtual cmu_interface interface_inst;                             
          cmu_seq_item seq_item_inst;
  
  int driver_count = 1;                                                                             // to control the clock cycles
    function new (string name = "cmu_driver", uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
	
   uvm_config_db#(virtual cmu_interface)::get(this,"*","virtual_interface_db", interface_inst);		//get the inputs set in the top.
  endfunction

  
  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);

  //  repeat($urandom_range(1,2))@(negedge interface_inst.clk)
	// reset logic ------------------------------------------
        
        interface_inst.global_reset        <=0; 
        interface_inst.write_enable        <=0; 
        interface_inst.write_address       <=0; 
        interface_inst.write_data          <=0; 
        interface_inst.secure_clock_enable <=0;
        interface_inst.source_clock_config <=0;
        interface_inst.source_clock_secure <=0;

               
        repeat(1)@( negedge interface_inst.source_clock_in1);


	    
   	    interface_inst.global_reset = 1;		// RTL is coming out of rst
  

	forever begin
	
      	@(negedge interface_inst.source_clock_in1);
	       seq_item_port.get_next_item(seq_item_inst);
	    `uvm_info(get_name(),$sformatf("step 3 : Inside driver - run phase - start"),UVM_MEDIUM)
     
            begin
        interface_inst.global_reset        <=   seq_item_inst.global_reset; 
        interface_inst.write_enable        <=    seq_item_inst.write_enable      ;  
        interface_inst.write_address       <=    seq_item_inst.write_address      ;
        interface_inst.write_data          <=    seq_item_inst.write_data         ;
        interface_inst.secure_clock_enable <=    seq_item_inst.secure_clock_enable;
        interface_inst.source_clock_config <=    seq_item_inst.source_clock_config;
        interface_inst.source_clock_secure <=    seq_item_inst.source_clock_secure;
            end
	  
      `uvm_info(get_name(),$sformatf("step 4 : inside driver - run phase - done"),UVM_MEDIUM)
      
      seq_item_port.item_done(seq_item_inst);
	
	end
	
  endtask

endclass

