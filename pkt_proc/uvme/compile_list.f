  
-INCDIR $tb_dir
-INCDIR $proj_dir
-INCDIR $tb_dir/uvme/PKT_PROC_EXT_MEM/uvme/  
-INCDIR $tb_dir/uvme/PKT_PROC_EXT_MEM/uvme/top/  
-INCDIR $tb_dir/uvme/PKT_PROC_EXT_MEM/uvme/top/tests/  
-INCDIR $tb_dir/uvme/PKT_PROC_EXT_MEM/uvme/top/packages/  
-INCDIR $tb_dir/uvme/PKT_PROC_EXT_MEM/uvme/top/interfaces/  
-INCDIR $tb_dir/uvme/PKT_PROC_EXT_MEM/uvme/top/tests/env/  
-INCDIR $tb_dir/uvme/PKT_PROC_EXT_MEM/uvme/top/tests/env/agents/  
-INCDIR $tb_dir/uvme/PKT_PROC_EXT_MEM/uvme/top/tests/sequences/  


$XCELIUMHOME/tools.lnx86/methodology/UVM/CDNS-1.1d/sv/src/uvm_pkg.sv

//---PS-PACKET_PROCESSOR_EXTERNAL_MEMORY-RTL-//
$proj_dir/RTL/PACKET_PROCESSOR_EXT_MEM/sync_fifo_top.sv
$proj_dir/RTL/PACKET_PROCESSOR_EXT_MEM/pp_fsm.sv
$proj_dir/RTL/PACKET_PROCESSOR_EXT_MEM/pp_top.sv      
$proj_dir/RTL/PACKET_PROCESSOR_EXT_MEM/ex_mem.sv      
$proj_dir/RTL/PACKET_PROCESSOR_EXT_MEM/fifo_mem.sv      
$proj_dir/RTL/PACKET_PROCESSOR_EXT_MEM/fifo.sv      
$proj_dir/RTL/PACKET_PROCESSOR_EXT_MEM/emif.sv   

//---PS-PACKET_PROCESSOR_EXTERNAL_MEMORY-Verif---//

$tb_dir/uvme/PKT_PROC_EXT_MEM/uvme/top/pkt_proc_ext_mem_define_lib.sv
$tb_dir/uvme/PKT_PROC_EXT_MEM/uvme/top/interfaces/pkt_proc_ext_mem_interface_tb.sv
//$tb_dir/uvme/PKT_PROC_EXT_MEM/uvme/top/interfaces/pkt_proc_ext_mem_assertions_tb.sv
$tb_dir/uvme/PKT_PROC_EXT_MEM/uvme/top/packages/pkt_proc_ext_mem_pkg.sv
$tb_dir/uvme/PKT_PROC_EXT_MEM/uvme/top/pkt_proc_ext_mem_tb_top.sv




