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

* Creation Date : 19-04-2023

* Last Modified : Wed 22 Feb 2023 08:00:28 PM IST

* Created By :                      Mohan 

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/


package mem_cntrl_pkg;
    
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
    `include "scoreboard_tb.sv"
    //`include "coverage_tb.sv"
    `include "env_tb.sv"
    
    // Importing Sequence files //
    `include "sequence_tb.sv"

    
    // Importing test files  //

    `include "base_test.sv"
    `include "random_test.sv"
    `include "ecc_reg_write_check_test.sv"
    `include "ecc_irg_reg_write_read_check_test.sv"
    `include "status_reg_write_check_test.sv"
    `include "ecc_off_mem_write_read_test.sv"
    `include "ecc_on_mem_write_read_single_bit_error_corr_n_detec_test.sv"
    `include "ecc_on_mem_write_read_double_bit_error_detec_test.sv"

endpackage

