//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////Copyright © 2022 Vivartan Technologies., All rights reserved////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//                                                                                                              //
//All works published under Zilla_Gen_0 by Vivartan Technologies is copyrighted by the Association and ownership// 
//of all right, title and interest in and to the works remains with Vivartan Technologies. No works or documents//
//published under Zilla_Gen_0 by Vivartan Technologies may be reproduced,transmitted or copied without the expre//
//-ss written permission of Vivartan Technologies will be considered as a violations of Copyright Act and it may//
//lead to legal action.                                                                                         //
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/*////////////////////////////////////////////////////////////////////////////////////////////////////////////////
* File Name :

* Purpose :

* Creation Date : 11-10-2023

* Last Modified : Mon 06 Nov 2023 08:57:36 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

class random_test extends base_test;
    
    // factory registration for this base_test class 
    `uvm_component_utils(random_test)


    int i,j;
    // parameterized constructor for this base_test component //
    function new(string name ,uvm_component parent);
        super.new(name,parent);
    endfunction
    
    // build Phase  //
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
    endfunction
    



    task run_phase(uvm_phase phase);
        phase.raise_objection(this);
	
        `uvm_info(get_name(),$sformatf("inside random test start"),UVM_MEDIUM)


        repeat(50)
        begin
        seq_inst.scenario               =   1   ;
        seq_inst.start(env_inst.agent_inst.sequencer_inst);
        end
       
        





        //seq_inst.scenario               =   2   ;
        //seq_inst.seq_GP_DMA_rstn            =   0   ;
        //seq_inst.seq_GP_DMA_sw_rstn         =   0   ;
        //seq_inst.seq_GP_DMA_en              =   0   ;
        //seq_inst.seq_GP_DMA_reg_en          =   0   ;
        //seq_inst.seq_GP_DMA_wr_addr         =   'h0    ;
        //seq_inst.seq_GP_DMA_wr_data         =   'h0    ;
        //seq_inst.seq_GP_DMA_rd_data_i       =   'h0    ;
        //seq_inst.start(env_inst.agent_inst.sequencer_inst);

        
        `uvm_info(get_name(),$sformatf("inside random test done "),UVM_MEDIUM)
        
        
        phase.drop_objection(this);
        uvm_test_done.set_drain_time(this,50);
    endtask




endclass



