/***********************************************************

File name   : riscv_interface.svh
Description : riscv interface to access :
                input-output signals of DUT, 
	        probed signals inside DUT and
	        backdoor access of register file and memory.  

***********************************************************/

`timescale 1ns/1ps

`include "define_lib.svh"
interface riscv_interface(input riscv_clk);
  logic          riscv_rst;                 //  reset signal
   //Internal signals - for print mailbox
  logic          mem_wr_en_1;                 //  Memory write enable
  logic  [31:0]  mem_wr_addr_1;               //  Memory write address
  logic  [31:0]  mem_wr_data_1;               //  Memory write data

  
  // signals access from  riscv_top
  logic          mem_wr_en;                 //  Memory write enable
  logic   [7:0]  mem_byte_en;               //  Memory strobe
  logic  [63:0]  mem_wr_addr;               //  Memory write address
  logic  [63:0]  mem_wr_data;               //  Memory write data
  logic          mem_rd_en;                 //  Memory read enable
  logic  [63:0]  mem_rd_addr;               //  Memory write address
  logic  [63:0]  mem_rd_data;               //  Memory write data
  logic          carry;                     //  ALU Carry flag
  logic          zero;                      //  ALU Zero flag
  logic          inst_rd;
  logic          mul_en;
  logic          div_en;
  logic          div_busy;
  logic          rem_en;
  logic          rem_busy;
  logic          inst_read_en;
  logic          decode_valid;
  //  signals probed inside RTL
  logic [31:0]   OUT_instruction;           //  Output Instruction at Instruction Memory
  logic [19:0]    PC;                        //  PC value at Instruction Memory
  logic [`DATA_WIDTH-1:0]   alu_out;                 //  ALU output
  logic          stall_pipeline;            //  Stall Pipeline at load hazard control 
  logic          stall_en;            //  Stall Pipeline at load hazard control 
  logic          reg_wr_en;                 //  Register file write enable
  logic  [4:0]   reg_wr_addr;               //  Register file write address
  logic  [63:0]  reg_wr_data;               //  Register file write data
  logic  [32:0]  alu_en;
  //csr related 
  logic  [11:0] csr_addr;
  logic  [63:0] csr_read_data;
  logic  [63:0] csr_write_data;
  logic  csr_write_en; //control signals.
  logic  csr_set_en;
  logic  csr_clear_en;
  logic  csr_read_en; 

  logic       interrupt_valid;
  logic       mie_set;
  logic       mie_clear;
  logic [7:0] zic_mmr_ack_id;
  logic       exception_valid;
  logic [63:0]exception_code;
  logic [7:0]exception_id;
  logic       ld_sd_misalign_valid;
  logic [63:0]ld_sd_misalign_addr;
  logic       instr_misalign_valid;
  logic [63:0]instr_misalign_addr;
  logic       invalid_instr_valid;
  logic [19:0]csr_mepc;
  logic       csr_mepc_write_valid;
  logic [7:0] interrupt_active_level_priority;
  logic [63:0]csr_mtvec;
  logic [7:0] csr_mcause;

  logic       mret_valid_i;
  logic [7:0] zic_mmr_eoi_id_o;
  logic    csr_mstatus_mie_i;

  logic         inst_mem_wr_en;  
  logic [19:0]  inst_mem_addr;
  logic [63:0]  inst_mem_wr_data;
  logic         inst_mem_rd_en; 
  logic [7:0]   inst_mem_strobe; 
  logic [63:0]  inst_mem_rd_data;


  //  register file and memory backdoor access signals
   logic  [63:0]  regfile  [31:0];

 //Dheeru logic   [7:0]  instr_mem  [`INST_MEM_END_ADDR_D:`INST_MEM_START_ADDR_D];


logic zic_mmr_write_en         ;
logic[15:0] zic_mmr_write_addr       ;
logic[31:0] zic_mmr_write_data       ;
logic zic_mmr_read_en          ;
logic[15:0] zic_mmr_read_addr 	   ;
logic zic_ack_read_valid_en    ;
logic zic_eoi_valid            ;
logic [47:0] global_int_enable_bit    ;
logic global_int_enable_valid  ;
logic zic_mmr_read_data        ;
logic highest_pending_lvl_pr   ;
 
// irq generation signals in assembly
logic [63:0] op1;
logic [63:0] op2;

logic [6:0] opcode;
logic [2:0] func3;
logic [6:0] func7;

logic [63:0] in1;
logic [63:0] in2;
 
 
 // GEN IRQ


  logic ext_int0_i;
  logic ext_int1_i;
  logic ext_int2_i;
  logic ext_int3_i;
  logic ext_int4_i;
  logic ext_int5_i;
  logic ext_int6_i;
  logic ext_int7_i;
  logic ext_int8_i;
  logic ext_int9_i;
  logic ext_int10_i;
  logic ext_int11_i;
  logic ext_int12_i;
  logic ext_int13_i;
  logic ext_int14_i;
  logic ext_int15_i;
  logic ext_int16_i;
  logic ext_int17_i;
  logic ext_int18_i;
  logic ext_int19_i;
  logic ext_int20_i;
  logic ext_int21_i;
  logic ext_int22_i;
  logic ext_int23_i;
  logic ext_int24_i;
  logic ext_int25_i;
  logic ext_int26_i;
  logic ext_int27_i;
  logic ext_int28_i;
  logic ext_int29_i;
  logic ext_int30_i;
  logic ext_int31_i;
  logic ext_int32_i;
  logic ext_int33_i;
  logic ext_int34_i;
  logic ext_int35_i;
  logic ext_int36_i;
  logic ext_int37_i;
  logic ext_int38_i;
  logic ext_int39_i;
  logic ext_int40_i;
  logic ext_int41_i;
  logic ext_int42_i;
  logic ext_int43_i;
  logic ext_int44_i;
  logic ext_int45_i;
  logic ext_int46_i;
  logic ext_int47_i;




  /////////////////
  
  logic jtag_TCK;
  logic jtag_TRSTn;
  logic jtag_TMS;
  logic jtag_TDI;
  logic jtag_TDO;



endinterface : riscv_interface



 

  
