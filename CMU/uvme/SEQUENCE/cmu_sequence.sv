class cmu_seq extends uvm_sequence#(cmu_seq_item);
   
  `uvm_object_utils(cmu_seq)
    
    cmu_seq_item seq_item_inst;

parameter WIDTH        = 32;

  
   	int		     scenario = 1                        ;
	int		     sequence_count = 1                  ;
    bit          seq_write_enable                    ;          
    bit[WIDTH-1:0]seq_write_address                   ;      
    bit[WIDTH-1:0]seq_write_data                      ;      
    bit[WIDTH-1:0]seq_secure_clock_enable             ;      
    bit          seq_global_reset                    ;      
    bit          seq_source_clock_config             ;  
    bit          seq_source_clock_secure             ;
     
  function new(string name = "cmu_seq");
    super.new(name);
    seq_item_inst = cmu_seq_item::type_id::create("seq_item_inst");
	set_response_queue_depth(500);
  endfunction
   
  virtual task body;
    `uvm_info(get_name(),$sformatf("step 2 : inside sequence"),UVM_MEDIUM)

      //scenarios 
      if(scenario == 1)begin
          `uvm_do_with(seq_item_inst,{seq_item_inst.global_reset==seq_global_reset;})
      end                                 
      
      if(scenario == 2)begin
            `uvm_do_with(seq_item_inst,{ seq_item_inst.global_reset  == seq_global_reset;
                                         seq_item_inst.write_enable  == seq_write_enable;
                                         seq_item_inst.write_address == seq_write_address;
                                         `

    `uvm_info(get_name(),$sformatf("step 5 : inside sequence done"),UVM_MEDIUM)

  endtask
   
endclass
