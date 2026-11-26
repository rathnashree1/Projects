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

* Last Modified : Tue 14 Nov 2023 11:40:19 AM IST

* Created By :                                      Mohan

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

class base_test extends uvm_test;
    
    // factory registration for this base_test class 
    `uvm_component_utils(base_test)
    
    // env and & sequence instance creation //
    env_tb         env_inst;  // uvm environment
    sequence_tb    seq_inst;  // uvm sequence


    // virtual interface //
    virtual mem_cntrl_interface_tb intf;

    // parameterized constructor for this base_test component //
    function new(string name="base_test" ,uvm_component parent);
        super.new(name,parent);
    endfunction
    
    // build Phase  //
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env_inst = env_tb::type_id::create("env_inst", this);
        seq_inst = sequence_tb::type_id::create("seq_inst");
        
        if(!uvm_config_db#(virtual mem_cntrl_interface_tb)::get(this, "", "virtual_interface", intf))
            `uvm_fatal("NO_VIF",{"virtual interface must be set for: ",get_full_name(),".intf -> interface instance"})

    endfunction
    
    
    task run_phase(uvm_phase phase);
        phase.raise_objection(this);
	
        `uvm_info(get_name(),$sformatf("inside base test"),UVM_MEDIUM)
 
	    seq_inst.scenario=1;
        seq_inst.start(env_inst.agent_inst.sequencer_inst);
	
        `uvm_info(get_name(),$sformatf("inside base test done "),UVM_MEDIUM)

        phase.drop_objection(this);
        uvm_test_done.set_drain_time(this,50);
    endtask
 
    virtual function void end_of_elaboration_phase(uvm_phase phase);
        super.end_of_elaboration_phase(phase);
        //uvm_top.print_topology(); 
     endfunction

endclass

