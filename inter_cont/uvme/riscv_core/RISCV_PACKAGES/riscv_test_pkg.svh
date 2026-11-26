/***********************************************************

File name   : riscv_test_pkg.svh
Description : includes test files

***********************************************************/

`include "uvm_macros.svh"

package riscv_test_pkg;

  import uvm_pkg::*;
  import riscv_pkg::*;
  //import cov_pkg::*;
  import mailbox_pkg::*;
  

  `include "RISCV_TESTS/riscv_base_test.svh"
  `include "RISCV_TESTS/riscv_r_type_test.svh"
  `include "RISCV_TESTS/riscv_i_type_test.svh"
  `include "RISCV_TESTS/riscv_sb_type_test.svh"
  `include "RISCV_TESTS/riscv_u_type_test.svh"
  `include "RISCV_TESTS/riscv_uj_type_test.svh"
  `include "RISCV_TESTS/riscv_arithematic_test.svh"
  `include "RISCV_TESTS/riscv_branch_test.svh"
  `include "RISCV_TESTS/riscv_load_test.svh"
  `include "RISCV_TESTS/riscv_store_test.svh"
  `include "RISCV_TESTS/riscv_mem_access_test.svh"
  `include "RISCV_TESTS/riscv_operation_test.svh"
  `include "RISCV_TESTS/riscv_alu_fwd_test.svh"
  `include "RISCV_TESTS/riscv_branch_fwd_test.svh"
  `include "RISCV_TESTS/riscv_fwd_ld_branch_test.svh"
  `include "RISCV_TESTS/riscv_fwd_store_ld_test.svh"
  `include "RISCV_TESTS/riscv_ujump_test.svh"
  `include "RISCV_TESTS/riscv_hexfile_test.svh"
  `include "RISCV_TESTS/riscv_csr_type_test.svh"
  `include "RISCV_TESTS/riscv_csri_type_test.svh"

endpackage
