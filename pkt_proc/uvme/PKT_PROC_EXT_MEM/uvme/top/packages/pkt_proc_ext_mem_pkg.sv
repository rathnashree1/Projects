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
* File Name :                       pkg.sv

* Purpose :

* Creation Date : 20-11-2023

* Last Modified : Mon 06 Mar 2023 04:09:13 PM IST

* Created By :Rathnasree 

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/


package pkt_proc_ext_mem_pkg;
    
    // importing uvm package //
    import uvm_pkg::*;
    `include "uvm_macros.svh" 


    //-----Importing Agent files------//
    `include "seq_item_tb.sv"
    `include "sequencer_tb.sv"
    `include "driver_tb.sv"
    `include "monitor_tb.sv"
        `include "agent_tb.sv"    


    //----Importing Environment files-------//
  //  `include "scoreboard_tb.sv"
    //`include "coverage_tb.sv"

    `include "env_tb.sv"
    
    // Importing Sequence files //
    `include "sequence_tb.sv"


    
    // Importing test files  //

    `include "base_test.sv"
    `include "reset_test.sv"
    `include "fifo_write_read_test.sv"
    `include "pp_drop_test.sv"

endpackage

