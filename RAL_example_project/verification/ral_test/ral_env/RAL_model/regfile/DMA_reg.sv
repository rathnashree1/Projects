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
* File Name : DMA_reg.sv

* Purpose :

* Creation Date : 11-07-2023

* Last Modified : Fri 03 Nov 2023 09:43:54 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/
//`include "/home/sgeuser30/Desktop/UVM_RAL_new/verification/rggen-sv-ral/rggen_ral_macros.svh"

 class register_0_reg_model extends rggen_ral_reg;
    rand rggen_ral_field status;
    function new(string name);
      super.new(name, 32, 0);
    endfunction
    function void build();
      `rggen_ral_create_field(status, 0, 31, "RW", 0, 31'h00000005, 1, -1, "")
    endfunction
  endclass

