class cmu_seq_item extends uvm_sequence_item;
    
parameter WIDTH        = 32;
          
     //INPUTS////////////////////////////  

 rand  logic               write_enable           ; 
 rand  logic   [WIDTH-1:0] write_address          ; 
 rand  logic   [WIDTH-1:0] write_data             ; 
 rand  logic   [WIDTH-1:0] secure_clock_enable    ; 
 rand  logic               global_reset           ; 
 rand  logic               source_clock_config    ; 
 rand  logic               source_clock_secure    ; 

  //outputs---------------------------  
  logic              clock_domain_output1   ; 
  logic              clock_domain_output2   ; 
  logic              clock_domain_output3   ; 
  logic              clock_domain_output4   ; 
  logic              clock_domain_output5   ; 
  logic              clock_domain_output6   ; 
  logic              clock_domain_output7   ; 
  logic              clock_domain_output8   ; 
  logic              clock_domain_output9   ; 
  logic              clock_domain_output10  ; 
  logic              clock_domain_output11  ; 
  logic              clock_domain_output12  ; 
  logic              clock_domain_output13  ; 
  logic              clock_domain_output14  ; 
  logic              clock_domain_output15  ; 
  logic              clock_domain_output16  ; 

  logic  [WIDTH-1:0] source_clock_status_register ; 
  logic  [WIDTH-1:0] clk_active_status_register   ; 
  logic  [WIDTH-1:0] clk_inactive_status_register ; 
  logic  [WIDTH-1:0] clk_domain_cmd_status_register ;
  logic  [WIDTH-1:0] clk_powersave_status_register ;
  
  
  function new(string name="cmu_seq_item");
    super.new(name);
  endfunction


	  `uvm_object_utils_begin(cmu_seq_item)
	   //uvm all on
       `uvm_field_int(write_enable          			  		                ,UVM_ALL_ON)
       `uvm_field_int(write_address         			  		                ,UVM_ALL_ON)
       `uvm_field_int(write_data           			  		                    ,UVM_ALL_ON)
       `uvm_field_int(secure_clock_enable         		                        ,UVM_ALL_ON)
       `uvm_field_int(global_reset          	  		                        ,UVM_ALL_ON)        
       `uvm_field_int(source_clock_config   		  		                    ,UVM_ALL_ON)        
       `uvm_field_int(source_clock_secure                                       ,UVM_ALL_ON)        
       `uvm_field_int(clock_domain_output1                                      ,UVM_ALL_ON)        
       `uvm_field_int(clock_domain_output2                                      ,UVM_ALL_ON)        
       `uvm_field_int(clock_domain_output3                                      ,UVM_ALL_ON)        
       `uvm_field_int(clock_domain_output4                                      ,UVM_ALL_ON)
       `uvm_field_int(clock_domain_output5          		                    ,UVM_ALL_ON)
       `uvm_field_int(clock_domain_output6    	  		                        ,UVM_ALL_ON)        
       `uvm_field_int(clock_domain_output7    		  		                    ,UVM_ALL_ON)        
       `uvm_field_int(clock_domain_output8                                      ,UVM_ALL_ON)        
       `uvm_field_int(clock_domain_output9                                      ,UVM_ALL_ON)        
       `uvm_field_int(clock_domain_output10                                     ,UVM_ALL_ON)        
       `uvm_field_int(clock_domain_output11                                     ,UVM_ALL_ON)        
       `uvm_field_int(clock_domain_output12                                     ,UVM_ALL_ON)        
       `uvm_field_int(clock_domain_output13                                     ,UVM_ALL_ON) 
       `uvm_field_int(clock_domain_output14                                     ,UVM_ALL_ON) 
       `uvm_field_int(clock_domain_output15                                     ,UVM_ALL_ON) 
       `uvm_field_int(clock_domain_output16                                     ,UVM_ALL_ON) 
       `uvm_field_int(source_clock_status_register                              ,UVM_ALL_ON)        
       `uvm_field_int(clk_active_status_register                                ,UVM_ALL_ON) 
       `uvm_field_int(clk_inactive_status_register                              ,UVM_ALL_ON) 
       `uvm_field_int(clk_domain_cmd_status_register                            ,UVM_ALL_ON) 
       `uvm_field_int(clk_powersave_status_register                             ,UVM_ALL_ON)         
               
	  `uvm_object_utils_end


endclass               
