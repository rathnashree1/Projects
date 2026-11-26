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
* File Name : package.sv

* Purpose :

* Creation Date : 03-07-2023


* Last Modified : Sun 02 Apr 2023 09:55:07 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

package dma_package;
    import uvm_pkg::*;
    import tue_pkg::*;

    `include "uvm_macros.svh"
    import rggen_ral_pkg::*;
 //sequences

    `include "./../ral_test/ral_env/agent_RAL/dma_seq_item.sv"
    `include "./../ral_test/ral_env/agent_RAL/dma_sequencer.sv"

//agent

    //`include "./../ral_test/ral_env/agent_RAL/dma_monitor.sv"
    `include "./../ral_test/ral_env/agent_RAL/dma_driver.sv"
    `include "./../ral_test/ral_env/agent_RAL/dma_agent.sv"
 
 //environment

   `include "./../ral_test/ral_env/RAL_model/regfile/DMA_reg.sv" 
   `include "./../ral_test/ral_env/RAL_model/regfile/DMA_block.sv" 
   `include "./../ral_test/ral_env/adapter/dma_adapter.sv"
   `include "./../ral_test/ral_env/env_dma.sv"

 //seq_file
    `include "./../sequence_RAL/uvm_hw_reg_seq.sv"
    `include "./../sequence_RAL/seq_dma.sv"

//test
    `include "./../ral_test/dma_model_base_test.sv"
    `include "./../ral_test/uvm_hw_reg_rst_test.sv"
    `include "./../ral_test/dma_reg_test.sv"

//---------------------------------------------------------------
endpackage




