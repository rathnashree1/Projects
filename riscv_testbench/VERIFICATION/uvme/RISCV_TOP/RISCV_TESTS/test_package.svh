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
* File Name : riscv_package.svh

* Purpose : package for riscv

* Creation Date : 17-03-2023

* Last Modified : Thu 04 May 2023 01:13:17 PM IST

* Created By :  sharon
*/

package test_package;
    import uvm_pkg::*;

    `include "uvm_macros.svh"
    
    import riscv_package::*;
    import mailbox_pkg::*;
  /*  //test
    `include "./../test/riscv_base_test.svh"
    `include "./../test/riscv_inst_test.svh"
    `include "./../test/riscv_sb_inst_test.svh"
    `include "./../test/riscv_i_inst_test.svh"
    `include "./../test/riscv_ld_test.svh"*/

   //test

    `include "RISCV_TOP/RISCV_TESTS/riscv_base_test.svh"
    `include "RISCV_TOP/RISCV_TESTS/riscv_r_type_arith.svh"
    `include "RISCV_TOP/RISCV_TESTS/riscv_r_type_shift.svh"
    `include "RISCV_TOP/RISCV_TESTS/riscv_i_type_arith.svh"
    `include "RISCV_TOP/RISCV_TESTS/riscv_i_type_shift.svh"
    `include "RISCV_TOP/RISCV_TESTS/riscv_i_type_load.svh"
    `include "RISCV_TOP/RISCV_TESTS/riscv_i_type_jalr.svh"
    `include "RISCV_TOP/RISCV_TESTS/riscv_s_type.svh"
    `include "RISCV_TOP/RISCV_TESTS/riscv_sb_type.svh"
    `include "RISCV_TOP/RISCV_TESTS/riscv_u_type.svh"
    `include "RISCV_TOP/RISCV_TESTS/riscv_uj_type.svh"


    //load and store test
    `include "RISCV_TOP/RISCV_TESTS/ld_lower_imm_sign_test.svh"
    `include "RISCV_TOP/RISCV_TESTS/ld_lower_imm_uns_test.svh"
    `include "RISCV_TOP/RISCV_TESTS/ld_random_imm_sign_test.svh"
    `include "RISCV_TOP/RISCV_TESTS/ld_random_imm_uns_test.svh"
    `include "RISCV_TOP/RISCV_TESTS/ld_upper_imm_sign_test.svh"
    `include "RISCV_TOP/RISCV_TESTS/ld_upper_imm_uns_test.svh"
    `include "RISCV_TOP/RISCV_TESTS/st_lower_imm_sign_test.svh"
    `include "RISCV_TOP/RISCV_TESTS/st_lower_imm_uns_test.svh"
    `include "RISCV_TOP/RISCV_TESTS/st_random_imm_sign_test.svh"
    `include "RISCV_TOP/RISCV_TESTS/st_random_imm_uns_test.svh"
    `include "RISCV_TOP/RISCV_TESTS/st_upper_imm_sign_test.svh"
    `include "RISCV_TOP/RISCV_TESTS/st_upper_imm_uns_test.svh"
     `include "RISCV_TOP/RISCV_TESTS/riscv_load_store.svh"
  
  endpackage
    


