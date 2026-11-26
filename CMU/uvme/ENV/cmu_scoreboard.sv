class cmu_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(cmu_scoreboard)

    uvm_analysis_imp #(cmu_seq_item,cmu_scoreboard) sb_port;     //Analysis port to receieve sequence item from monitor  

    cmu_seq_item    cmuq[$];                                     //Queue for storing sequence item from monitor


    //Constructor
    function new(string name = "scoreboard", uvm_component parent = null);
      super.new (name,parent);
    endfunction
    
    //Build Phase
    function void build_phase (uvm_phase phase);
      super.build_phase(phase);
    //  $display("Inside Build phase of Scoreboard");
      sb_port = new("sb_port", this);
    endfunction
    
    //Write function- receieves seq_item from monitor
    virtual function void write (input cmu_seq_item cmu_seq_i);
      cmuq.push_back(cmu_seq_i);                                           //stores the received seq item
    endfunction
    
    //Scoreboard Outputs

    
    //local variables

      
   task run_phase(uvm_phase phase);
        cmu_seq_item seq_q;
       
	forever
	  begin
		//wait until queue gets the data
		wait(cmuq.size()> 0);
				
		//collect the data from queue to seq_item_inst;
		seq_q = cmuq.pop_front();

                 endtask

endclass 
     
