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
* File Name :                       sequencer_tb.sv

* Purpose :

* Creation Date : 11-10-2023

* Last Modified : Thu 12 Oct 2023 12:06:39 AM IST

* Created By :                      Mohan

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/


// this is also a component //
class sequencer_tb extends uvm_sequencer#(seq_item_tb);
    `uvm_component_utils(sequencer_tb) // factory registration of the  sequencer_tb class
    

    // since its a component we have two parameters -> one is current class name and another is uvm_component -> parent //
    function new(string name = "sequencer_tb", uvm_component parent);
        super.new(name,parent);    
        // type here any logic if required
    endfunction 
  
endclass
