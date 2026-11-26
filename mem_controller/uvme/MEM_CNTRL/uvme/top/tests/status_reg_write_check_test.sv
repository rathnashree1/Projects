//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////Copyright © 2022 PravegaSemi PVT LTD., All rights reserved//////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//                                                                                                              //
//All works published under Zilla_Gen_0 by PravegaSemi PVT LTD is copyrighted by the Association and ownership  // 
//of all right, title and interest in and to the works remains with PravegaSemi PVT LTD. No works or documents  //
//published under Zilla_Gen_0 by PravegaSemi PVT LTD may be reproduced,transmitted or copied without the express//
//written permission of PravegaSemi PVT LTD will be considered as a violations of Copyright Act and it may lead //
//to legal action.                                                                                         //
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/*////////////////////////////////////////////////////////////////////////////////////////////////////////////////
* File Name :

* Purpose :

* Creation Date : 08-11-2023

* Last Modified : Mon 13 Nov 2023 11:20:04 AM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/
class status_reg_write_check_test extends base_test;
    
    // factory registration for this base_test class 
    `uvm_component_utils(status_reg_write_check_test)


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
	
        `uvm_info(get_name(),$sformatf("inside status_reg_write_check_test start"),UVM_MEDIUM)


       //ecc_reg_on   Write 
        seq_inst.scenario               =   3   ;
        seq_inst.sq_i_pwrite            =   1'b1   ;
        seq_inst.sq_i_paddr             =   10'h000   ;
        seq_inst.sq_i_pwdata            =   32'h0000_0001   ;
        seq_inst.start(env_inst.agent_inst.sequencer_inst);

   //     //ecc_reg_on   read 
   //     seq_inst.scenario               =   3   ;
   //     seq_inst.sq_i_pwrite            =   1'b0   ;
   //     seq_inst.sq_i_paddr             =   10'h008   ;
   //     seq_inst.sq_i_pwdata            =   32'h0000_0000   ;
   //     seq_inst.start(env_inst.agent_inst.sequencer_inst);       

       //ecc_reg_off   Write 
        seq_inst.scenario               =   3   ;
        seq_inst.sq_i_pwrite            =   1'b1   ;
        seq_inst.sq_i_paddr             =   10'h000   ;
        seq_inst.sq_i_pwdata            =   32'h0000_0000   ;
        seq_inst.start(env_inst.agent_inst.sequencer_inst);

    //    //ecc_reg_off   read 
    //    seq_inst.scenario               =   3   ;
    //    seq_inst.sq_i_pwrite            =   1'b0   ;
    //    seq_inst.sq_i_paddr             =   10'h008   ;
    //    seq_inst.sq_i_pwdata            =   32'h0000_0000   ;
    //    seq_inst.start(env_inst.agent_inst.sequencer_inst);  

        `uvm_info(get_name(),$sformatf("inside status_reg_write_check_test done "),UVM_MEDIUM)
        
        
        phase.drop_objection(this);
        uvm_test_done.set_drain_time(this,50);
    endtask




endclass








