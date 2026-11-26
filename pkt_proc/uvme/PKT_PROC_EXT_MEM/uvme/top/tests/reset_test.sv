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
* File Name : reset_test.sv

* Purpose : Reset condition 

* Creation Date : 20-11-2023

* Last Modified : Wed 06 Dec 2023 03:02:50 PM IST

* Created By :  Rathnasree

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/


class reset_test extends base_test;

    `uvm_component_utils(reset_test)

     

    function new(string name ,uvm_component parent);
        super.new(name,parent);
    endfunction

     virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

    endfunction
    

    task run_phase(uvm_phase phase);
        phase.raise_objection(this);
	
        `uvm_info(get_name(),$sformatf("inside reset test start"),UVM_MEDIUM)


      //Setting sequence 
        seq_inst.scenario       = 1;
        seq_inst.seq_pp_rst          = 0;
        seq_inst.start(env_inst.agent_inst.sequencer_inst);


        seq_inst.scenario       = 1;
        seq_inst.seq_pp_rst          = 1;
        seq_inst.start(env_inst.agent_inst.sequencer_inst); 
        
        phase.drop_objection(this);
        uvm_test_done.set_drain_time(this,50);
    endtask

endclass

