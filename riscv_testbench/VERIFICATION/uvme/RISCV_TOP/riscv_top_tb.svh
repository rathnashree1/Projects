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
* File Name : riscv_top.sv

* Purpose : top tb

* Creation Date : 30-03-2023

* Last Modified : Fri 05 May 2023 05:11:50 PM IST

* Created By :  sharon
*/

`ifdef FIRMWARE
    `define UVM_EN 0
`else
    `define UVM_EN 1
`endif



parameter DWIDTH = 32;

`timescale 1ns/1ps
class random_value;
    rand bit [31:0] gpr_value;
    constraint c1{ gpr_value % 4 == 0;
                   gpr_value inside {[294912:557055]};
                   //294912 < gpr_value < 557055;
                   }
endclass


module riscv_top_tb;

    import uvm_pkg::*;
    
    import riscv_package::*;
    import test_package::*;
    `include "uvm_macros.svh"


//registers for clock
    bit TCK;
    bit risc_clk = 0;

//input clock generation 100MHZ
        always #5 risc_clk = ~risc_clk;    


//DM interface
    //riscv_intf intf_dm (intf_i.risc_clk);




//interface instance
     riscv_intf intf_i( risc_clk,
                        TCK
                        );

    write_back_interface wb_intf(intf_i.risc_clk);
    ldst_out_intf intf_ls(intf_i.risc_clk);
    

 //Decode interface
    decode_intf intf_dcd (intf_i.risc_clk);
       

//-------------------------------------------- config db connection for agent (for test)----------------------------------//
    initial begin
            
            uvm_config_db#(virtual riscv_intf)::set(uvm_root::get(),"*", "riscv_intf", intf_i);
            uvm_config_db#(virtual decode_intf)::set(uvm_root::get(),"*", "decode_intf",intf_dcd);
            uvm_config_db#(virtual write_back_interface)::set(uvm_root::get(),"*", "write_back_interface", wb_intf);
	        uvm_config_db#(virtual ldst_out_intf)::set(uvm_root::get(),"*", "ldst_out_intf", intf_ls); //Load store interface 
            run_test(" ");

    end


//----------------------------------------------------------wave dump------------------------------------------------------//

        initial begin
        //$monitor("\n========>\nPc Value : in tb top: %5h\n<========\n",intf_i.dut_pc);
            $shm_open("wave.shm");
            //$shm_probe("*");
            $shm_probe("ACTMF");
            //$shm_probe("test_package.agent_dm.data_mem");
        end

//---------------------------------------------------------RTL instance----------------------------------------------------//
        
    riscv_top DUT (
                                    
                                    .risc_clk                   (intf_i.risc_clk                        ),
                                    .TCK                        (intf_i.TCK                             ),
                                    .risc_rst                   (intf_i.risc_rst                        ),
                                    .ext_int0_i	                ( intf_i.ext_int0_i	                    ),
                                    .ext_int1_i	                ( intf_i.ext_int1_i	                    ),
                                    .ext_int2_i	                ( intf_i.ext_int2_i	                    ),
                                    .ext_int3_i	                ( intf_i.ext_int3_i	                    ),
                                    .ext_int4_i	                ( intf_i.ext_int4_i	                    ),
                                    .ext_int5_i                 ( intf_i.ext_int5_i                     ),
                                    .ext_int6_i	                ( intf_i.ext_int6_i	                    ),
                                    .ext_int7_i	                ( intf_i.ext_int7_i	                    ),
                                    .ext_int8_i	                ( intf_i.ext_int8_i	                    ),
                                    .ext_int9_i	                ( intf_i.ext_int9_i	                    ),
                                    .ext_int10_i	            ( intf_i.ext_int10_i	                ),
                                    .ext_int11_i	            ( intf_i.ext_int11_i	                ),
                                    .ext_int12_i	            ( intf_i.ext_int12_i	                ),
                                    .ext_int13_i	            ( intf_i.ext_int13_i	                ),
                                    .ext_int14_i	            ( intf_i.ext_int14_i	                ),
                                    .ext_int15_i	            ( intf_i.ext_int15_i	                ),
                                    .ext_int16_i	            ( intf_i.ext_int16_i	                ),
                                    .ext_int17_i	            ( intf_i.ext_int17_i	                ),
                                    .ext_int18_i	            ( intf_i.ext_int18_i	                ),
                                    .ext_int19_i	            ( intf_i.ext_int19_i	                ),
                                    .ext_int20_i	            ( intf_i.ext_int20_i	                ),
                                    .ext_int21_i	            ( intf_i.ext_int21_i	                ),
                                    .ext_int22_i	            ( intf_i.ext_int22_i	                ),
                                    .ext_int23_i	            ( intf_i.ext_int23_i	                ),
                                    .ext_int24_i	            ( intf_i.ext_int24_i	                ),
                                    .ext_int25_i	            ( intf_i.ext_int25_i	                ),
                                    .ext_int26_i	            ( intf_i.ext_int26_i	                ),
                                    .ext_int27_i	            ( intf_i.ext_int27_i	                ),
                                    .ext_int28_i	            ( intf_i.ext_int28_i	                ),
                                    .ext_int29_i	            ( intf_i.ext_int29_i	                ),
                                    .ext_int30_i	            ( intf_i.ext_int30_i	                ),
                                    .ext_int31_i	            ( intf_i.ext_int31_i	                ),
                                    .ext_int32_i	            ( intf_i.ext_int32_i	                ),
                                    .ext_int33_i	            ( intf_i.ext_int33_i	                ),
                                    .ext_int34_i	            ( intf_i.ext_int34_i	                ),
                                    .ext_int35_i	            ( intf_i.ext_int35_i	                ),
                                    .ext_int36_i	            ( intf_i.ext_int36_i	                ),
                                    .ext_int37_i	            ( intf_i.ext_int37_i	                ),
                                    .ext_int38_i	            ( intf_i.ext_int38_i	                ),
                                    .ext_int39_i	            ( intf_i.ext_int39_i	                ),
                                    .ext_int40_i	            ( intf_i.ext_int40_i	                ),
                                    .ext_int41_i	            ( intf_i.ext_int41_i	                ),
                                    .ext_int42_i	            ( intf_i.ext_int42_i	                ),
                                    .ext_int43_i	            ( intf_i.ext_int43_i	                ),
                                    .ext_int44_i	            ( intf_i.ext_int44_i	                ),
                                    .ext_int45_i	            ( intf_i.ext_int45_i	                ),
                                    .ext_int46_i	            ( intf_i.ext_int46_i	                ),
                                    .TRST                       (intf_i.TRST                            ),
                                    .TMS                        (intf_i.TMS                             ),
                                    .TDI                        (intf_i.TDI                             ),
                                    .ilmb_ce                    (1'b1                                   ),
                                    .ilmb_ready                 (1'b1                                   ),
                                    .ilmb_rst                   (1'b1                                   ),
                                    .ilmb_ue                    (1'b1                                   ),
                                    .ilmb_wait                  (1'b1                                   ),
                                    .carry		                (intf_i.carry		                    ),
                                    .zero		                (intf_i.zero		                    ),
                                    .ret_func_valid             (intf_i.ret_func_valid                  ),
                                    .TDO                        (intf_i.TDO                             ),
                                    .tdo_en                     (intf_i.tdo_en                          ),
                                    .reset_uart_o               (intf_i.reset_uart_o                    ),
                                    .data_mem_read_data_i       (intf_i.data_mem_read_data_i            ),
                                    .data_mem_write_en_o        (intf_i.data_mem_write_en_o             ),
                                    .data_mem_write_data_o      (intf_i.data_mem_write_data_o           ),
                                    .data_mem_write_addr_o      (intf_i.data_mem_write_addr_o           ),
                                    .data_mem_strobe_o          (intf_i.data_mem_strobe_o               ),
                                    .data_mem_read_en_o         (intf_i.data_mem_read_en_o              ),
                                    .data_mem_read_addr_o       (intf_i.data_mem_read_addr_o            ),
                                    .z_im_read_data_i           (intf_i.z_im_read_data_i                ),
                                    .z_im_write_en_o            (intf_i.z_im_write_en_o                 ),
                                    .z_instruction_addr_o       (intf_i.z_instruction_addr_o            ),
                                    .z_im_write_data_o          (intf_i.z_im_write_data_o               ),
                                    .z_im_write_data_strobe_o   (intf_i.z_im_write_data_strobe_o        ),
                                    .z_im_read_en_o             (intf_i.z_im_read_en_o                  ),
                                    .im_addr_strobe             (intf_i.im_addr_strobe                  )
                                                                        
                                                                        );


    assign intf_i.dut_pc = DUT.pc;
  assign intf_i.PC                = DUT.instruction_memory_inst.z_im_read_addr_o;
  assign intf_i.branch_valid      = DUT.zpc_top_inst.zilla_pc_update_inst.branch_valid_i;

   // assign intf_i.dut_pc = DUT.pc;
/////--------------------------------------loading gpr value into an array-------------------------------///////
   
       
  // always @(posedge risc_clk)
  //      begin
  //          foreach(intf_ls.reg_data[i])
  //              begin
  //                  intf_ls.reg_data[i] = DUT.reg_file_inst.dp_ram_inst.regfile[i];
  //                  //`uvm_info("INSIDE TOP",$sformatf("The value of Register[%0d]= %0h",i, intf_ls.reg_data[i]),UVM_MEDIUM);
  //              end
  //      end

   assign intf_ls.reg_data[0] =  DUT.reg_file_inst.dp_ram_inst.regfile[0];
   assign intf_ls.reg_data[1] =  DUT.reg_file_inst.dp_ram_inst.regfile[1];
   assign intf_ls.reg_data[2] =  DUT.reg_file_inst.dp_ram_inst.regfile[2];
   assign intf_ls.reg_data[3] =  DUT.reg_file_inst.dp_ram_inst.regfile[3];
   assign intf_ls.reg_data[4] =  DUT.reg_file_inst.dp_ram_inst.regfile[4];
   assign intf_ls.reg_data[5] =  DUT.reg_file_inst.dp_ram_inst.regfile[5];
   assign intf_ls.reg_data[6] =  DUT.reg_file_inst.dp_ram_inst.regfile[6];
   assign intf_ls.reg_data[7] =  DUT.reg_file_inst.dp_ram_inst.regfile[7];
   assign intf_ls.reg_data[8] =  DUT.reg_file_inst.dp_ram_inst.regfile[8];
   assign intf_ls.reg_data[9] =  DUT.reg_file_inst.dp_ram_inst.regfile[9];
   assign intf_ls.reg_data[10] =  DUT.reg_file_inst.dp_ram_inst.regfile[10];
   assign intf_ls.reg_data[11] =  DUT.reg_file_inst.dp_ram_inst.regfile[11];
   assign intf_ls.reg_data[12] =  DUT.reg_file_inst.dp_ram_inst.regfile[12];
   assign intf_ls.reg_data[13] =  DUT.reg_file_inst.dp_ram_inst.regfile[13];
   assign intf_ls.reg_data[14] =  DUT.reg_file_inst.dp_ram_inst.regfile[14];
   assign intf_ls.reg_data[15] =  DUT.reg_file_inst.dp_ram_inst.regfile[15];
   assign intf_ls.reg_data[16] =  DUT.reg_file_inst.dp_ram_inst.regfile[16];
   assign intf_ls.reg_data[17] =  DUT.reg_file_inst.dp_ram_inst.regfile[17];
   assign intf_ls.reg_data[18] =  DUT.reg_file_inst.dp_ram_inst.regfile[18];
   assign intf_ls.reg_data[19] =  DUT.reg_file_inst.dp_ram_inst.regfile[19];
   assign intf_ls.reg_data[20] =  DUT.reg_file_inst.dp_ram_inst.regfile[20];
   assign intf_ls.reg_data[21] =  DUT.reg_file_inst.dp_ram_inst.regfile[21];
   assign intf_ls.reg_data[22] =  DUT.reg_file_inst.dp_ram_inst.regfile[22];
   assign intf_ls.reg_data[23] =  DUT.reg_file_inst.dp_ram_inst.regfile[23];
   assign intf_ls.reg_data[24] =  DUT.reg_file_inst.dp_ram_inst.regfile[24];
   assign intf_ls.reg_data[25] =  DUT.reg_file_inst.dp_ram_inst.regfile[25];
   assign intf_ls.reg_data[26] =  DUT.reg_file_inst.dp_ram_inst.regfile[26];
   assign intf_ls.reg_data[27] =  DUT.reg_file_inst.dp_ram_inst.regfile[27];
   assign intf_ls.reg_data[28] =  DUT.reg_file_inst.dp_ram_inst.regfile[28];
   assign intf_ls.reg_data[29] =  DUT.reg_file_inst.dp_ram_inst.regfile[29];
   assign intf_ls.reg_data[30] =  DUT.reg_file_inst.dp_ram_inst.regfile[30];
   assign intf_ls.reg_data[31] =  DUT.reg_file_inst.dp_ram_inst.regfile[31];


///------------------------------------Execution stage Input-----------------------------------------------//

  assign intf_ls.PC              =  DUT.zpc_top_inst.zilla_pc_update_inst.instr_read_addr_o[19:0]; 
  assign intf_ls.reg_wr_en       =  DUT.reg_file_inst.dp_ram_inst.wr_en;
  assign intf_ls.reg_wr_addr     =  DUT.reg_file_inst.dp_ram_inst.wr_addr[4:0]; 
  assign intf_ls.reg_wr_data     =  DUT.reg_file_inst.dp_ram_inst.datain[31:0]; 
  assign intf_ls.stall_en        =  DUT.load_hazard_ctrl_inst.stall_en; 
  assign intf_ls.stall_pipeline  =  DUT.load_hazard_ctrl_inst.stall_pipeline;
  assign intf_ls.base_addr       =  DUT.addr_gen_rs1_data[31:0];
  assign intf_ls.rs1_data        =  DUT.reg_file_inst.rs1_data;
  //assign intf_ls.alu_data            =  DUT.addr_gen_inst.alu_data;
  //assign intf_ls.mem_wb_data         =  DUT.addr_gen_inst.mem_wb_data;
  //assign intf_ls.wb_data             =  DUT.addr_gen_inst.wb_data;
  assign intf_ls.id_ex_reg_wr_en     =  DUT.addr_gen_inst.id_ex_reg_wr_en;
  assign intf_ls.id_ex_mem_wr_en     =  DUT.addr_gen_inst.id_ex_mem_wr_en;
  assign intf_ls.id_ex_mem_rd_en     =  DUT.addr_gen_inst.id_ex_mem_rd_en;
  assign intf_ls.id_ex_rd            =  DUT.addr_gen_inst.id_ex_rd;
  assign intf_ls.id_ex_rs1           =  DUT.addr_gen_inst.id_ex_rs1;
  assign intf_ls.ex_mem_rd           =  DUT.addr_gen_inst.ex_mem_rd;
  assign intf_ls.mem_wb_rd           =  DUT.addr_gen_inst.mem_wb_rd;
  assign intf_ls.ex_mem_reg_wr_en    =  DUT.addr_gen_inst.ex_mem_reg_wr_en;
  assign intf_ls.mem_wb_reg_wr_en    =  DUT.addr_gen_inst.mem_wb_reg_wr_en;
  assign intf_ls.rd_data             =  DUT.mem_out;
  assign intf_ls.fwd_a               =  DUT.fwd_inst.forward_a;
  assign intf_ls.fwd_b               =  DUT.fwd_inst.forward_b;

  assign intf_ls.de_ld_sd_addr_o =  DUT.addr_gen_inst.de_ld_sd_addr_o;
  assign intf_ls.z_instruction_o      =  DUT.zpc_top_inst.z_instruction_o;
  assign intf_ls.rs2_out         =  DUT.reg_file_inst.dp_ram_inst.dataout2; 

  assign intf_ls.ld_valid_o      =  DUT.addr_gen_inst.ld_valid_o;
  assign intf_ls.sd_valid_o      =  DUT.addr_gen_inst.sd_valid_o;
  //forward signals 
  assign intf_ls.alu_data        = DUT.addr_gen_inst.alu_data[31:0];
  assign intf_ls.mem_wb_data     = DUT.addr_gen_inst.mem_wb_data[31:0];
  assign intf_ls.wb_data         = DUT.addr_gen_inst.wb_data[31:0];
  assign intf_ls.fwd             = DUT.addr_gen_inst.fwd[1:0];

  assign intf_i.pc               = DUT.instruction_memory_inst.z_im_read_addr_o;
  assign intf_i.instruction      =  DUT.instr_decode.instruction;
  assign intf_i.opcode           =  DUT.instr_decode.opcode;
  assign intf_i.func3            =  DUT.instr_decode.func3;
  assign intf_i.func7            =  DUT.instr_decode.func7;
  assign intf_i.imm              =  DUT.instr_decode.imm_r;
  assign intf_i.rs1              =  DUT.instr_decode.rs1;
  assign intf_i.rs2              =  DUT.instr_decode.rs2;
  assign intf_i.rd               =  DUT.instr_decode.rd;
  assign intf_i.reg_data[0]          =  DUT.reg_file_inst.dp_ram_inst.regfile[0] ;
  assign intf_i.reg_data[1]          =  DUT.reg_file_inst.dp_ram_inst.regfile[1] ;
  assign intf_i.reg_data[2]          =  DUT.reg_file_inst.dp_ram_inst.regfile[2] ;
  assign intf_i.reg_data[3]          =  DUT.reg_file_inst.dp_ram_inst.regfile[3] ;
  assign intf_i.reg_data[4]          =  DUT.reg_file_inst.dp_ram_inst.regfile[4] ;
  assign intf_i.reg_data[5]          =  DUT.reg_file_inst.dp_ram_inst.regfile[5] ;
  assign intf_i.reg_data[6]          =  DUT.reg_file_inst.dp_ram_inst.regfile[6] ;
  assign intf_i.reg_data[7]          =  DUT.reg_file_inst.dp_ram_inst.regfile[7] ;
  assign intf_i.reg_data[8]          =  DUT.reg_file_inst.dp_ram_inst.regfile[8] ;
  assign intf_i.reg_data[9]          =  DUT.reg_file_inst.dp_ram_inst.regfile[9] ;
  assign intf_i.reg_data[10]         =  DUT.reg_file_inst.dp_ram_inst.regfile[10];
  assign intf_i.reg_data[11]         =  DUT.reg_file_inst.dp_ram_inst.regfile[11];
  assign intf_i.reg_data[12]         =  DUT.reg_file_inst.dp_ram_inst.regfile[12];
  assign intf_i.reg_data[13]         =  DUT.reg_file_inst.dp_ram_inst.regfile[13];
  assign intf_i.reg_data[14]         =  DUT.reg_file_inst.dp_ram_inst.regfile[14];
  assign intf_i.reg_data[15]         =  DUT.reg_file_inst.dp_ram_inst.regfile[15];
  assign intf_i.reg_data[16]         =  DUT.reg_file_inst.dp_ram_inst.regfile[16];
  assign intf_i.reg_data[17]         =  DUT.reg_file_inst.dp_ram_inst.regfile[17];
  assign intf_i.reg_data[18]         =  DUT.reg_file_inst.dp_ram_inst.regfile[18];
  assign intf_i.reg_data[19]         =  DUT.reg_file_inst.dp_ram_inst.regfile[19];
  assign intf_i.reg_data[20]         =  DUT.reg_file_inst.dp_ram_inst.regfile[20];
  assign intf_i.reg_data[21]         =  DUT.reg_file_inst.dp_ram_inst.regfile[21];
  assign intf_i.reg_data[22]         =  DUT.reg_file_inst.dp_ram_inst.regfile[22];
  assign intf_i.reg_data[23]         =  DUT.reg_file_inst.dp_ram_inst.regfile[23];
  assign intf_i.reg_data[24]         =  DUT.reg_file_inst.dp_ram_inst.regfile[24];
  assign intf_i.reg_data[25]         =  DUT.reg_file_inst.dp_ram_inst.regfile[25];
  assign intf_i.reg_data[26]         =  DUT.reg_file_inst.dp_ram_inst.regfile[26];
  assign intf_i.reg_data[27]         =  DUT.reg_file_inst.dp_ram_inst.regfile[27];
  assign intf_i.reg_data[28]         =  DUT.reg_file_inst.dp_ram_inst.regfile[28];
  assign intf_i.reg_data[29]         =  DUT.reg_file_inst.dp_ram_inst.regfile[29];
  assign intf_i.reg_data[30]         =  DUT.reg_file_inst.dp_ram_inst.regfile[30];
  assign intf_i.reg_data[31]         =  DUT.reg_file_inst.dp_ram_inst.regfile[31];


  assign wb_intf.out               =  DUT.mem_reg_mux.out;
  assign intf_dcd.func7            =  DUT.instr_decode.func7;
  assign intf_dcd.instruction      =  DUT.instr_decode.instruction_r;
  assign intf_dcd.opcode           =  DUT.instr_decode.opcode;
  assign intf_dcd.func3            =  DUT.instr_decode.func3;
  assign intf_dcd.imm              =  DUT.instr_decode.imm_r;
  assign intf_dcd.rs1              =  DUT.instr_decode.rs1;
  assign intf_dcd.rs2              =  DUT.instr_decode.rs2;
  assign intf_dcd.rd               =  DUT.instr_decode.rd;
  assign intf_dcd.valid            =  DUT.instr_decode.decode_instruction_valid_i;

  assign intf_i.mem_wr_en            = DUT.data_mem_inst.data_mem_write_en;
  assign intf_i.mem_wr_addr          = DUT.data_mem_inst.data_mem_write_addr;
  assign intf_i.mem_wr_data          = DUT.data_mem_inst.data_mem_write_data;

assign wb_intf.forward_a             =  DUT.fwd_inst.forward_a;
assign wb_intf.forward_b             =  DUT.fwd_inst.forward_b;
assign wb_intf.alu_out               =  DUT.fwd_inst.alu_out;


//----------------------------------------loading gpr registers----------------------------------------------------//
    //always @(negedge risc_clk)
if(`UVM_EN)
begin

   // initial
   always @(negedge risc_clk)
                begin
                    random_value obj1;
                    obj1 = new();
                    obj1.randomize();
                    for (int i =0 ; i< 32; i++)
                        begin
                            if(i == 0)
                                 DUT.reg_file_inst.dp_ram_inst.regfile[i] = 'h0;
                        	else
                             //DUT.reg_file_inst.dp_ram_inst.regfile[i] = {2{$urandom}};
                             // For R - Type Test
                                begin
                                     DUT.reg_file_inst.dp_ram_inst.regfile[i] = obj1.gpr_value;   
                                    // $display("The gpr value is %0h", obj1.gpr_value);
             			//   DUT.reg_file_inst.dp_ram_inst.regfile[i] = {2{$urandom}};     // For R - Type Test
             			//   DUT.reg_file_inst.dp_ram_inst.regfile[i] = 'h48120;        // For Load and Store Tests
                			//DUT.reg_file_inst.dp_ram_inst.regfile[i] = 'h8100;         // For Branch and Jump Tests
    			    end
                                // For S - Type and I - Type Tests



                         end
    
                end
end          
/*else                          //added on 22nd sept by Mohan
    begin
                                  
        initial
        begin
            
            for (int i =0 ; i< 32; i++)
            DUT.reg_file_inst.dp_ram_inst.regfile[i] = 'b0;   

        end

    end
*/
endmodule
