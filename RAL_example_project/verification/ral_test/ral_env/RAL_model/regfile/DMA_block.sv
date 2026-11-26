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
* File Name : DMA_block.sv

* Purpose :

* Creation Date : 11-07-2023

* Last Modified : Fri 03 Nov 2023 09:44:10 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/
//`include "/home/sgeuser30/Desktop/UVM_RAL_new/verification/rggen-sv-ral/rggen_ral_macros.svh"
  class DMA_block_model extends rggen_ral_block;
    rand register_0_reg_model register_0;
    function new(string name);
      super.new(name, 4, 0);
    endfunction
    function void build();
      `rggen_ral_create_reg(register_0, '{}, 5'h00, "RW", "g_register_0.u_register")
    endfunction
  endclass
