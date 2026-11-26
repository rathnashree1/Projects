  
-INCDIR $tb_dir
-INCDIR $proj_dir
-INCDIR $tb_dir/uvme/MEM_CNTRL/uvme/  
-INCDIR $tb_dir/uvme/MEM_CNTRL/uvme/top/  
-INCDIR $tb_dir/uvme/MEM_CNTRL/uvme/top/tests/  
-INCDIR $tb_dir/uvme/MEM_CNTRL/uvme/top/packages/  
-INCDIR $tb_dir/uvme/MEM_CNTRL/uvme/top/interfaces/  
-INCDIR $tb_dir/uvme/MEM_CNTRL/uvme/top/tests/env/  
-INCDIR $tb_dir/uvme/MEM_CNTRL/uvme/top/tests/env/agents/  
-INCDIR $tb_dir/uvme/MEM_CNTRL/uvme/top/tests/env/adapter/  
-INCDIR $tb_dir/uvme/MEM_CNTRL/uvme/top/tests/env/RAL/  
-INCDIR $tb_dir/uvme/MEM_CNTRL/uvme/top/tests/env/coverages/  
-INCDIR $tb_dir/uvme/MEM_CNTRL/uvme/top/tests/env/scoreboards/  
-INCDIR $tb_dir/uvme/MEM_CNTRL/uvme/top/tests/sequences/  


$XCELIUMHOME/tools.lnx86/methodology/UVM/CDNS-1.1d/sv/src/uvm_pkg.sv

//---PS-MEMORY_CONTROLLER-RTL-//
$proj_dir/RTL/MEM_Controller/parity_calculator_wr.sv
$proj_dir/RTL/MEM_Controller/data_encoding.sv
$proj_dir/RTL/MEM_Controller/data_decoding.sv
$proj_dir/RTL/MEM_Controller/parity_calculator_rd.sv
$proj_dir/RTL/MEM_Controller/err_det_corr.sv
$proj_dir/RTL/MEM_Controller/ECC_encoding_top.sv
$proj_dir/RTL/MEM_Controller/ECC_decoding_top.sv

$proj_dir/RTL/MEM_Controller/rggen_files/rggen_rtl_macros.vh 
$proj_dir/RTL/MEM_Controller/rggen_files/rggen_adapter_common.v 
$proj_dir/RTL/MEM_Controller/rggen_files/rggen_register_common.v 
$proj_dir/RTL/MEM_Controller/rggen_files/rggen_address_decoder.v 
$proj_dir/RTL/MEM_Controller/rggen_files/rggen_axi4lite_skid_buffer.v 
$proj_dir/RTL/MEM_Controller/rggen_files/rggen_mux.v 
$proj_dir/RTL/MEM_Controller/rggen_files/rggen_apb_adapter.v 
$proj_dir/RTL/MEM_Controller/rggen_files/rggen_apb_bridge.v 
$proj_dir/RTL/MEM_Controller/rggen_files/rggen_axi4lite_adapter.v 
$proj_dir/RTL/MEM_Controller/rggen_files/rggen_axi4lite_bridge.v 
$proj_dir/RTL/MEM_Controller/rggen_files/rggen_bit_field.v 
$proj_dir/RTL/MEM_Controller/rggen_files/rggen_bit_field_w01trg.v
$proj_dir/RTL/MEM_Controller/rggen_files/rggen_default_register.v
$proj_dir/RTL/MEM_Controller/rggen_files/rggen_external_register.v
$proj_dir/RTL/MEM_Controller/rggen_files/rggen_indirect_register.v
$proj_dir/RTL/MEM_Controller/rggen_files/rggen_or_reducer.v
$proj_dir/RTL/MEM_Controller/rggen_files/rggen_wishbone_adapter.v 
$proj_dir/RTL/MEM_Controller/rggen_files/rggen_wishbone_bridge.v 

$proj_dir/RTL/MEM_Controller/MC_CSR_reg.sv
$proj_dir/RTL/MEM_Controller/Memory_Controller_ECC.sv
$proj_dir/RTL/MEM_Controller/single_port_ram.sv
$proj_dir/RTL/MEM_Controller/Zilla_mem_ctrl_Top.sv  





//---PS-MEMORY_CONTROLLER-Verif---//

$tb_dir/uvme/MEM_CNTRL/uvme/top/mem_cntrl_define_lib.sv
$tb_dir/uvme/MEM_CNTRL/uvme/top/interfaces/mem_cntrl_interface_tb.sv
//$tb_dir/uvme/MEM_CNTRL/uvme/top/interfaces/mem_cntrl_assertions_tb.sv
$tb_dir/uvme/MEM_CNTRL/uvme/top/packages/mem_cntrl_pkg.sv
$tb_dir/uvme/MEM_CNTRL/uvme/top/mem_cntrl_tb_top.sv



