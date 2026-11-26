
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
* File Name :agent_tb.sv

* Purpose :

* Creation Date : 20-11-2023

* Last Modified : Wed 22 Nov 2023 02:59:56 PM IST

* Created By :  Rathnasree

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/



// agnet class //
//  its a compontent //
class agent_tb extends uvm_agent;
    // agnet class extends uvm_agent which is derived from uvm_component library
    
    `uvm_component_utils(agent_tb) // factory registartion of this agent class
    
    // creating instances for sequencer, driver and Monitor
    sequencer_tb    sequencer_inst;
    driver_tb       driver_inst;
    monitor_tb      monitor_inst;

    // paraeteraised constructor for this class // 
    function new (string name ,uvm_component parent);
        super.new(name,parent); // since we are inherited uvm_agent -> parent class uvm_agent is also intialized by calling the super.new(name,parent)
    endfunction

    // Build Phase //
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        // Creating objects for sequencer, driver and monitor instances//
        sequencer_inst          =   sequencer_tb::type_id::create("sequencer_inst",this);
        driver_inst             =   driver_tb::type_id::create("driver_inst",this);
        monitor_inst            =   monitor_tb::type_id::create("monitor_inst",this);
    endfunction
    

    // Connect Phase //
    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        driver_inst.seq_item_port.connect(sequencer_inst.seq_item_export); // Port connectivity from sequencer to driver for packet information transmission //
    endfunction


endclass
