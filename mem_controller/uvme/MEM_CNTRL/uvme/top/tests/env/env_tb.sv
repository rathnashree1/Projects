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

* Last Modified : Wed 22 Feb 2023 08:00:53 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/



class env_tb extends uvm_env;
    
    // factory registration of the ratelimiter_env //
    `uvm_component_utils(env_tb) 
    
    // agent , scoreboard and coverage
    agent_tb agent_inst;
    scoreboard_tb   sb_inst;
    //coverage_tb        coverage_inst;
    


    // parameterized constructor//
    function new(string     name="env_tb",  uvm_component parent);
        super.new(name,parent);
    endfunction
    
    //  Build Phase //
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        agent_inst                  =   agent_tb::type_id::create("agent_inst",this);
        sb_inst                  =   scoreboard_tb::type_id::create("sb_inst",this);
        //coverage_inst            =   coverage_tb::type_id::create("coverage_inst",this);

    endfunction
    
    //  Connect Phase //
  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    agent_inst.monitor_inst.port_con1.connect(sb_inst.sb_port_con1);
    //agent_inst.monitor_inst.port_con1.connect(coverage_inst.analysis_export);
    
	
  endfunction

endclass
