/***********************************************************

File name   : riscv_ref_alu.svh
Description : functions declaration to operate the 
              input instructions 

***********************************************************/

class riscv_ref_alu extends uvm_object;

  `uvm_object_utils(riscv_ref_alu)
  
  
  static logic         [`DATA_WIDTH-1:0]  reg_memory     [31:0];
  static logic         [`DATA_WIDTH-1:0]  csr_memory     [4096:0]; 
   logic unsigned      [11:0]  csr_addr;  //CSR register address


  static logic          [7:0]  memory    [int];

  logic[15:0]zic_ctl_address[$]={16'h1003,16'h1007,16'h100B,16'h100F,16'h1013,16'h1017,16'h101B,16'h101F,16'h1023,16'h1027,16'h102B,16'h102F,16'h1033,16'h1037,16'h103B,16'h103F,
                                 16'h1043,16'h1047,16'h104B,16'h104F,16'h1053,16'h1057,16'h105B,16'h105F,16'h1063,16'h1067,16'h106B,16'h106F,16'h1073,16'h1077,16'h107B,16'h107F,
                                 16'h1083,16'h1087,16'h108B,16'h108F,16'h1093,16'h1097,16'h109B,16'h109F,16'h10A3,16'h10A7,16'h10AB,16'h10AF,16'h10B3,16'h10B7,16'h10BB,16'h10BF};
  static logic [7:0] zic_mem [int];


  static logic         [19:0]  program_counter = 20'h08100;
         logic        [127:0]  mul_temp;
         logic signed [127:0]  operand1;
         logic signed [127:0]  operand2;
         logic signed  [`DATA_WIDTH-1:0]  immediate;
         logic         [`DATA_WIDTH-1:0]  temp_data;
	     logic signed   [`DATA_WIDTH-1:0]  sign_temp_data;
         logic         [31:0]  temp;
	 logic signed   [31:0]  sign_temp;
         logic                 carry = 0;
         logic                 zero_flag = 0;

         logic         [`DATA_WIDTH:0]  alu_out;
         logic         [63:0]  read_address;
         logic         [63:0]  write_address;
         logic                 branch_enable = 0;
         logic                 branch_disable = 0;
         logic                 branch_stall = 0;
         logic         [19:0]  temp_pc;
         logic         [7:0]  strobe;
         logic         [7:0]  temp_active_lvl_priority =0;
         logic         [7:0] prev_lvl_priority = 0;

         logic         [11:0] temp_int_id =0 ;
         logic         [11:0] temp_eoi_id =0 ;
         logic         [11:0] csr_temp_exception_id =0 ; 
         logic         [11:0] temp_exception_id =0;
  static logic                temp_trap =0;
  static logic                temp_interrupt =0 ;
  static logic                temp_exception =0 ;
  static logic        interrupt_active =0;
  static logic        return_valid =0;
  static logic                csr_temp_trap =0;
  static logic                temp_return =0;
  static logic                temp_ret =0;
  static logic                csr_temp_interrupt =0 ;
  static logic                csr_temp_exception =0 ;
  static int                int_cnt =0 ;
  static int               interrupt_index =0;
         logic         [19:0]  interrupted_pc;
         logic         [19:0]  ivt_pc ; //interrupt vector table PC
         logic         [19:0]  return_pc; //after mret
  static logic         [19:0]  mtvec_base =0 ;


  logic [7:0] enable_mem [int];
  logic [7:0]  h_v ;
  logic [7:0] current_level;
  logic [7:0] eoi_id;
  logic [47:0] pending_bit;
  logic [47:0] check_pending = 0;
  int location ;
  int id;
  logic [47:0] id_bits = '1;


  //int x;
  //int y;
  
  
  static bit  interrupt_en[];
  static bit  [11:0] interrupt_id[];
  static bit  [19:0] ivt_pc_addr[];
  static bit  [7:0]  interrupt_lvl_priority[];
  static bit  [11:0] nested_interrupt_id[];
  static bit  [7:0]  nested_interrupt_lvl_priority[];
  static bit  [19:0] interrupted_mepc[];
  static bit  mret_valid[];


         logic                  init_zicbase = 0 ;
         logic          [63:0] reg_rs1_data;
         logic            [63:0] temp_event_data;
         logic           [63:0] temp_counter_data;
         bit  mcycle_correction = 0 ;
         bit  minstret_correction =0 ;
   
     logic [11:0] counter_address [$] = {12'hB03,12'hB04,12'hB05,12'hB06,12'hB07,12'hB08,12'hB09,12'hB0A,12'hB0B,12'hB0C,12'hB0D,12'hB0E,12'hB0F,
	                            12'hB10,12'hB11,12'hB12,12'hB13,12'hB14,12'hB15,12'hB16,12'hB17,12'hB18,12'hB19,12'hB1A,12'hB1B,12'hB1C,12'hB1D, 12'hB1E,12'hB1F};
     logic [11:0] event_address [$] = {12'h323,12'h324,12'h325,12'h326,12'h327,12'h328,12'h329,12'h32A,12'h32B,12'h32C,12'h32D,12'h32E,12'h32F,
	                            12'h330,12'h331,12'h332,12'h333,12'h334,12'h335,12'h336,12'h337,12'h338,12'h339,12'h33A,12'h33B,12'h33C,12'h33D,12'h33E,12'h33F};
  

//------To ground register_0------------//
  extern task reg_0();
  extern task csr_reg();
  extern function void reset_zic_priority_values();
	  
	  
//--------------R_TYPE_INSTRUCTION--------------//
  extern function void add_operation(riscv_txn temp_in_instruction);
  extern function void sub_operation(riscv_txn temp_in_instruction);
  extern function void sll_operation(riscv_txn temp_in_instruction);  
  extern function void srl_operation(riscv_txn temp_in_instruction);
  extern function void sra_operation(riscv_txn temp_in_instruction);	
  extern function void and_operation(riscv_txn temp_in_instruction);
  extern function void or_operation(riscv_txn temp_in_instruction);
  extern function void xor_operation(riscv_txn temp_in_instruction);
  extern function void slt_operation(riscv_txn temp_in_instruction);
  extern function void sltu_operation(riscv_txn temp_in_instruction);
	
  extern function void addw_operation(riscv_txn temp_in_instruction);
  extern function void subw_operation(riscv_txn temp_in_instruction);
  extern function void sllw_operation(riscv_txn temp_in_instruction);
  extern function void srlw_operation(riscv_txn temp_in_instruction);
  extern function void sraw_operation(riscv_txn temp_in_instruction); 
	  
  extern function void mul_operation(riscv_txn temp_in_instruction);
  extern function void mulh_operation(riscv_txn temp_in_instruction);
  extern function void mulhu_operation(riscv_txn temp_in_instruction);
  extern function void mulhsu_operation(riscv_txn temp_in_instruction);
  extern function void div_operation(riscv_txn temp_in_instruction);
  extern function void divu_operation(riscv_txn temp_in_instruction);
  extern function void rem_operation(riscv_txn temp_in_instruction);
  extern function void remu_operation(riscv_txn temp_in_instruction);

//---------------I_TYPE_INSTRUCTION---------------//
  extern function void addi_operation(riscv_txn temp_in_instruction);
  extern function void mret_operation(riscv_txn temp_in_instruction);
  extern function void slli_operation(riscv_txn temp_in_instruction);
  extern function void srli_operation(riscv_txn temp_in_instruction);
  extern function void srai_operation(riscv_txn temp_in_instruction);
  extern function void andi_operation(riscv_txn temp_in_instruction);	
  extern function void ori_operation(riscv_txn temp_in_instruction);	
  extern function void xori_operation(riscv_txn temp_in_instruction);
  extern function void slti_operation(riscv_txn temp_in_instruction);
  extern function void sltiu_operation(riscv_txn temp_in_instruction);
    
  extern function void addiw_operation(riscv_txn temp_in_instruction);
  extern function void slliw_operation(riscv_txn temp_in_instruction);
  extern function void srliw_operation(riscv_txn temp_in_instruction);
  extern function void sraiw_operation(riscv_txn temp_in_instruction); 
	  
  extern function void lb_operation(riscv_txn temp_in_instruction);
  extern function void lh_operation(riscv_txn temp_in_instruction);
  extern function void lw_operation(riscv_txn temp_in_instruction);
  extern function void ld_operation(riscv_txn temp_in_instruction);
  extern function void lbu_operation(riscv_txn temp_in_instruction);
  extern function void lhu_operation(riscv_txn temp_in_instruction);
  extern function void lwu_operation(riscv_txn temp_in_instruction);
  
  extern function void jalr_operation(riscv_txn temp_in_instruction);


//-------------CSR_FORMAT_INSTRUCTION and CSRI_FORMAT_INSTRUCTION --------------//
  extern function void csrrs_operation(riscv_txn temp_probe_csr, riscv_txn temp_in_instruction);
  extern function void csrrw_operation(riscv_txn temp_probe_csr, riscv_txn temp_in_instruction);
  extern function void csrrc_operation(riscv_txn temp_probe_csr, riscv_txn temp_in_instruction);

  extern function void trap_entry(riscv_txn temp_probe_interrupt, riscv_txn temp_in_instruction);
  extern function void trap_exit (riscv_txn temp_probe_interrupt, riscv_txn temp_in_instruction);
  extern function void zic_operation(riscv_txn temp_probe_zic, riscv_txn temp_in_instruction);
  extern function void config_reg(riscv_txn temp_probe_zic);

//-------------S_FORMAT_INSTRUCTION--------------//
  extern function void sb_operation(riscv_txn temp_in_instruction);
  extern function void sh_operation(riscv_txn temp_in_instruction);
  extern function void sw_operation(riscv_txn temp_in_instruction);   
  extern function void sd_operation(riscv_txn temp_in_instruction);
	  
//-------------SB_FORMAT_INSTRUCTION-------------//
  extern function void beq_operation(riscv_txn temp_in_instruction);
  extern function void bne_operation(riscv_txn temp_in_instruction);
  extern function void bge_operation(riscv_txn temp_in_instruction);
  extern function void bgeu_operation(riscv_txn temp_in_instruction);
  extern function void blt_operation(riscv_txn temp_in_instruction);
  extern function void bltu_operation(riscv_txn temp_in_instruction);

//-------------U_TYPE_INSTRUCTION----------------//  
  extern function void auipc_operation(riscv_txn temp_in_instruction);
  extern function void lui_operation(riscv_txn temp_in_instruction);  	  
    
//-------------UJ_TYPE_INSTRUCTION---------------//
  extern function void jal_operation(riscv_txn temp_in_instruction);

//-------------INVALID_INSTRUCTION---------------//
  extern function void invalid_operation(riscv_txn temp_in_instruction);

// --- new addition
extern function void rol_operation(riscv_txn temp_in_instruction);  //
  extern function void ror_operation(riscv_txn temp_in_instruction);
  extern function void roli_operation(riscv_txn temp_in_instruction);
  extern function void rori_operation(riscv_txn temp_in_instruction);
  extern function void mvir_operation(riscv_txn temp_in_instruction);
  extern function void mviru_operation(riscv_txn temp_in_instruction);

  extern function void cgt_operation(riscv_txn temp_in_instruction); //
  extern function void cgte_operation(riscv_txn temp_in_instruction);
  extern function void cgtu_operation(riscv_txn temp_in_instruction);
  extern function void cgteu_operation(riscv_txn temp_in_instruction);
  extern function void clt_operation(riscv_txn temp_in_instruction);
  extern function void clte_operation(riscv_txn temp_in_instruction);
  extern function void cltu_operation(riscv_txn temp_in_instruction);
  extern function void clteu_operation(riscv_txn temp_in_instruction);
  extern function void ceq_operation(riscv_txn temp_in_instruction);
  extern function void cne_operation(riscv_txn temp_in_instruction);

  extern function void mulw_operation(riscv_txn temp_in_instruction);  //
  extern function void divw_operation(riscv_txn temp_in_instruction);
  extern function void divuw_operation(riscv_txn temp_in_instruction);
  extern function void remw_operation(riscv_txn temp_in_instruction);
  extern function void remuw_operation(riscv_txn temp_in_instruction);
endclass : riscv_ref_alu

//------Grounding register_0--------//
task riscv_ref_alu :: reg_0();
  reg_memory[0] = '0;
  forever
  begin
    @(reg_memory[0])
    reg_memory[0] = '0;
  end
endtask : reg_0

//------Grounding register_0--------//
task riscv_ref_alu :: csr_reg();
  foreach(csr_memory[i]) begin
   csr_memory[i]='0; //4096
  end
  csr_memory[768] =  64'h0000000000001800; //mstatus register : Machine mode : 11 (bit 12:11)
  csr_memory[769] =  64'h8000000000000000; // MISA register : [63:62] : 10
  //csr_memory[3008]=  64'h0000000000011000; // mzicbase : 0x11000

 forever
  begin
    @(csr_memory[769][63:62]) //0x301 - MISA
    csr_memory[769][63:62] = 2'b10; 
    @(csr_memory[768][12:11])  //0x300 - mstatus 
      csr_memory[768][12:11] =  2'b11; //pin : 12:11 : to be 1 always
   // @(csr_memory[3008][17:13]) // 0xBC0 - mzicbase
     // csr_memory[3008][17:13]=  5'b10001; 
   end
endtask : csr_reg

//zic memory map : updated for default level and priority values
function void riscv_ref_alu :: reset_zic_priority_values();
   zic_mem[16'h1003]=8'hff;//zic_int_ctl[0]
   zic_mem[16'h1007]=8'hfb;//zic_int_ctl[1]
   zic_mem[16'h100B]=8'hf7;//zic_int_ctl[2]
   zic_mem[16'h100F]=8'hf3;//zic_int_ctl[3]
   zic_mem[16'h1013]=8'hef;//zic_int_ctl[4]
   zic_mem[16'h1017]=8'heb;//zic_int_ctl[5]
   zic_mem[16'h101B]=8'he7;//zic_int_ctl[6]
   zic_mem[16'h101F]=8'hdf;//zic_int_ctl[7]
   zic_mem[16'h1023]=8'hdb;//zic_int_ctl[8]
   zic_mem[16'h1027]=8'hd7;//zic_int_ctl[9]
   zic_mem[16'h102B]=8'hd3;//zic_int_ctl[10]
   zic_mem[16'h102F]=8'hcf;//zic_int_ctl[11]
   zic_mem[16'h1033]=8'hcb;//zic_int_ctl[12]
   zic_mem[16'h1037]=8'hc7;//zic_int_ctl[13]
   zic_mem[16'h103B]=8'hbf;//zic_int_ctl[14]
   zic_mem[16'h103F]=8'hbb;//zic_int_ctl[15]
   zic_mem[16'h1043]=8'hb7;//zic_int_ctl[16]
   zic_mem[16'h1047]=8'hb3;//zic_int_ctl[17]
   zic_mem[16'h104B]=8'haf;//zic_int_ctl[18]
   zic_mem[16'h104F]=8'hab;//zic_int_ctl[19]
   zic_mem[16'h1053]=8'h9f;//zic_int_ctl[20]
   zic_mem[16'h1057]=8'h9b;//zic_int_ctl[21]
   zic_mem[16'h105B]=8'h97;//zic_int_ctl[22]
   zic_mem[16'h105F]=8'h93;//zic_int_ctl[23]
   zic_mem[16'h1063]=8'h8f;//zic_int_ctl[24]
   zic_mem[16'h1067]=8'h8b;//zic_int_ctl[25]
   zic_mem[16'h106B]=8'h87;//zic_int_ctl[26]
   zic_mem[16'h106F]=8'h7f;//zic_int_ctl[27]
   zic_mem[16'h1073]=8'h7b;//zic_int_ctl[28]
   zic_mem[16'h1077]=8'h77;//zic_int_ctl[29]
   zic_mem[16'h107B]=8'h73;//zic_int_ctl[30]
   zic_mem[16'h107F]=8'h6f;//zic_int_ctl[31]
   zic_mem[16'h1083]=8'h6b;//zic_int_ctl[32]
   zic_mem[16'h1087]=8'h67;//zic_int_ctl[33]
   zic_mem[16'h108B]=8'h5f;//zic_int_ctl[34]
   zic_mem[16'h108F]=8'h5b;//zic_int_ctl[35]
   zic_mem[16'h1093]=8'h57;//zic_int_ctl[36]
   zic_mem[16'h1097]=8'h53;//zic_int_ctl[37]
   zic_mem[16'h109B]=8'h4f;//zic_int_ctl[38]
   zic_mem[16'h109F]=8'h4b;//zic_int_ctl[39]
   zic_mem[16'h10A3]=8'h47;//zic_int_ctl[40]
   zic_mem[16'h10A7]=8'h3f;//zic_int_ctl[41]
   zic_mem[16'h10AB]=8'h3b;//zic_int_ctl[42]
   zic_mem[16'h10AF]=8'h37;//zic_int_ctl[43]
   zic_mem[16'h10B3]=8'h33;//zic_int_ctl[44]
   zic_mem[16'h10B7]=8'h2f;//zic_int_ctl[45]
   zic_mem[16'h10BB]=8'h2b;//zic_int_ctl[46]
   zic_mem[16'h10BF]=8'h27;//zic_int_ctl[47]  
endfunction



//------------------------------------------------------------------R_TYPE_INSTRUCTIONS--------------------------------------------------------------------------//
//-----ADD_OPERATION-------//
function void riscv_ref_alu::add_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    {carry,reg_memory[temp_in_instruction.rd]} =  reg_memory[temp_in_instruction.rs1] + reg_memory[temp_in_instruction.rs2];
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : add_operation

//-----SUB_OPERATION-------//
function void riscv_ref_alu::sub_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    {carry,reg_memory[temp_in_instruction.rd]} =  reg_memory[temp_in_instruction.rs1] - reg_memory[temp_in_instruction.rs2];
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : sub_operation

//-----SLL_OPERATION-------//
function void riscv_ref_alu::sll_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    `ifdef ZILLA_64_BIT 
    reg_memory[temp_in_instruction.rd] =  reg_memory[temp_in_instruction.rs1] << reg_memory[temp_in_instruction.rs2][5:0];
    `elsif ZILLA_32_BIT  
    reg_memory[temp_in_instruction.rd] =  reg_memory[temp_in_instruction.rs1] << reg_memory[temp_in_instruction.rs2][4:0]; //32bit
    `endif
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : sll_operation

//-----SRL_OPERATION-------//
function void riscv_ref_alu::srl_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
     
  `ifdef ZILLA_64_BIT 
     reg_memory[temp_in_instruction.rd] =  reg_memory[temp_in_instruction.rs1] >> reg_memory[temp_in_instruction.rs2][5:0];
  `elsif ZILLA_32_BIT 
     reg_memory[temp_in_instruction.rd] =  reg_memory[temp_in_instruction.rs1] >> reg_memory[temp_in_instruction.rs2][4:0];
  `endif
     alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : srl_operation

//-----SRA_OPERATION-------//
function void riscv_ref_alu::sra_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
	  sign_temp_data = reg_memory[temp_in_instruction.rs1];
  `ifdef ZILLA_64_BIT 
	  reg_memory[temp_in_instruction.rd] = sign_temp_data >>> reg_memory[temp_in_instruction.rs2][5:0];
  `elsif ZILLA_32_BIT 
	  reg_memory[temp_in_instruction.rd] = sign_temp_data >>> reg_memory[temp_in_instruction.rs2][4:0];
  `endif
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : sra_operation

//-----AND_OPERATION-------//
function void riscv_ref_alu::and_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    reg_memory[temp_in_instruction.rd] =  reg_memory[temp_in_instruction.rs1] & reg_memory[temp_in_instruction.rs2];
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : and_operation

//------OR_OPERATION--------//
function void riscv_ref_alu::or_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    reg_memory[temp_in_instruction.rd] =  reg_memory[temp_in_instruction.rs1] | reg_memory[temp_in_instruction.rs2];
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : or_operation

//-----XOR_OPERATION--------//
function void riscv_ref_alu::xor_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    reg_memory[temp_in_instruction.rd] =  reg_memory[temp_in_instruction.rs1] ^ reg_memory[temp_in_instruction.rs2];
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : xor_operation
	  
//-----SLT_OPERATION-------//
function void riscv_ref_alu::slt_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = $signed(reg_memory[temp_in_instruction.rs1]);
    operand2 = $signed(reg_memory[temp_in_instruction.rs2]);
    reg_memory[temp_in_instruction.rd] = operand1<operand2? 64'd1:64'd0;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : slt_operation
	  
//-----SLTU_OPERATION-------//
function void riscv_ref_alu::sltu_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    reg_memory[temp_in_instruction.rd] = (reg_memory[temp_in_instruction.rs1] < reg_memory[temp_in_instruction.rs2])? 64'd1:64'd0;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : sltu_operation
    
//-----ADDW_OPERATION-------//
function void riscv_ref_alu::addw_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    {carry,temp} = reg_memory[temp_in_instruction.rs1][31:0] + reg_memory[temp_in_instruction.rs2][31:0];
    reg_memory[temp_in_instruction.rd] =  {{32{temp[31]}},temp};
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : addw_operation
    
//-----SUBW_OPERATION-------//
function void riscv_ref_alu::subw_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    {carry,temp} = reg_memory[temp_in_instruction.rs1][31:0] - reg_memory[temp_in_instruction.rs2][31:0];
    reg_memory[temp_in_instruction.rd] =  {{32{temp[31]}},temp};
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : subw_operation

//-----SLLW_OPERATION-------//
function void riscv_ref_alu::sllw_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    temp = reg_memory[temp_in_instruction.rs1][31:0] << reg_memory[temp_in_instruction.rs2][4:0];
    reg_memory[temp_in_instruction.rd] =  {{32{temp[31]}},temp};
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : sllw_operation
    
//-----SRLW_OPERATION-------//
function void riscv_ref_alu::srlw_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    temp = reg_memory[temp_in_instruction.rs1][31:0] >> reg_memory[temp_in_instruction.rs2][4:0];
    reg_memory[temp_in_instruction.rd] =  {{32{temp[31]}},temp};
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : srlw_operation
    
//-----SRAW_OPERATION-------//
function void riscv_ref_alu::sraw_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
	  sign_temp = reg_memory[temp_in_instruction.rs1][31:0];
    temp = sign_temp >>> reg_memory[temp_in_instruction.rs2][4:0];
    reg_memory[temp_in_instruction.rd] =  {{32{temp[31]}},temp};
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : sraw_operation

//-----	MUL_OPERATION-------//
function void riscv_ref_alu::mul_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = $signed(reg_memory[temp_in_instruction.rs1]);
    operand2 = $signed(reg_memory[temp_in_instruction.rs2]);
    mul_temp = operand1 * operand2;
    reg_memory[temp_in_instruction.rd] = mul_temp[63:0];
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : mul_operation

//-----	MULW_OPERATION-------//
function void riscv_ref_alu::mulw_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = $signed(reg_memory[temp_in_instruction.rs1][31:0]);
    operand2 = $signed(reg_memory[temp_in_instruction.rs2][31:0]);
    mul_temp = operand1 * operand2;
    reg_memory[temp_in_instruction.rd]  = $signed(mul_temp[31:0]);
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : mulw_operation

//-----	MULH_OPERATION-------//
function void riscv_ref_alu::mulh_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = $signed(reg_memory[temp_in_instruction.rs1]);
    operand2 = $signed(reg_memory[temp_in_instruction.rs2]);
    mul_temp = operand1 * operand2;
  `ifdef ZILLA_64_BIT 
    reg_memory[temp_in_instruction.rd] = mul_temp[127:64];
  `elsif ZILLA_32_BIT 
    reg_memory[temp_in_instruction.rd] = mul_temp[63:32];
  `endif
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : mulh_operation

//-----	MULHU_OPERATION-------//
function void riscv_ref_alu::mulhu_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    mul_temp = reg_memory[temp_in_instruction.rs1] * reg_memory[temp_in_instruction.rs2];
  `ifdef ZILLA_64_BIT 
    reg_memory[temp_in_instruction.rd] = mul_temp[127:64];
  `elsif ZILLA_32_BIT 
    reg_memory[temp_in_instruction.rd] = mul_temp[63:32];
  `endif
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : mulhu_operation

//-----	MULHSU_OPERATION-------//
function void riscv_ref_alu::mulhsu_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = $signed(reg_memory[temp_in_instruction.rs1]);
    operand2 = reg_memory[temp_in_instruction.rs2];
    mul_temp = operand1 * operand2;
  `ifdef ZILLA_64_BIT 
    reg_memory[temp_in_instruction.rd] = mul_temp[127:64];
  `elsif ZILLA_32_BIT 
    reg_memory[temp_in_instruction.rd] = mul_temp[63:32];
  `endif
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : mulhsu_operation

//------DIV_OPERATION------- //
function void riscv_ref_alu::div_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    if(reg_memory[temp_in_instruction.rs2]!=0)
    begin
      operand1 = $signed(reg_memory[temp_in_instruction.rs1]);
      operand2 = $signed(reg_memory[temp_in_instruction.rs2]);
      reg_memory[temp_in_instruction.rd] = operand1/operand2;
     end
    else
    reg_memory[temp_in_instruction.rd] = 64'hFFFF_FFFF_FFFF_FFFF;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : div_operation

//------DIVU_OPERATION-------//
function void riscv_ref_alu::divu_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = reg_memory[temp_in_instruction.rs1];
    operand2 = reg_memory[temp_in_instruction.rs2];
    if(reg_memory[temp_in_instruction.rs2]!=0)
      reg_memory[temp_in_instruction.rd] =  operand1 / operand2;
    else
      reg_memory[temp_in_instruction.rd] =  64'hFFFF_FFFF_FFFF_FFFF;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : divu_operation

//------DIVW_OPERATION------- //
function void riscv_ref_alu::divw_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = $signed(reg_memory[temp_in_instruction.rs1][31:0]);
    operand2 = $signed(reg_memory[temp_in_instruction.rs2][31:0]);
    if(operand2!=0)
    begin
      mul_temp = operand1 / operand2;
      reg_memory[temp_in_instruction.rd]  =  $signed(mul_temp[31:0]);
     end
    else
    reg_memory[temp_in_instruction.rd] = 64'hFFFF_FFFF_FFFF_FFFF;
    alu_out = (reg_memory[temp_in_instruction.rd]); 
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : divw_operation

//------DIVUW_OPERATION-------//
function void riscv_ref_alu::divuw_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = reg_memory[temp_in_instruction.rs1][31:0];
    operand2 = reg_memory[temp_in_instruction.rs2][31:0];
    if(operand2!=0)
    begin      
      mul_temp = operand1 / operand2;
      reg_memory[temp_in_instruction.rd]  =  $signed(mul_temp[31:0]);
    end
    else
      reg_memory[temp_in_instruction.rd] = 64'hFFFF_FFFF_FFFF_FFFF;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : divuw_operation

//------REM_OPERATION------ //
function void riscv_ref_alu::rem_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = $signed(reg_memory[temp_in_instruction.rs1]);
    operand2 = $signed(reg_memory[temp_in_instruction.rs2]);
    if(reg_memory[temp_in_instruction.rs2]!=0)
    begin
      reg_memory[temp_in_instruction.rd] = operand1%operand2;
    end
    else
      reg_memory[temp_in_instruction.rd] = reg_memory[temp_in_instruction.rs1] ;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : rem_operation

//------REMU_OPERATION------ //
function void riscv_ref_alu::remu_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = (reg_memory[temp_in_instruction.rs1]);
    operand2 = (reg_memory[temp_in_instruction.rs2]);
    if(reg_memory[temp_in_instruction.rs2]!=0)
      reg_memory[temp_in_instruction.rd] =  operand1%operand2;
    else
      reg_memory[temp_in_instruction.rd] =reg_memory[temp_in_instruction.rs1] ;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : remu_operation

//------REMW_OPERATION------ //
function void riscv_ref_alu::remw_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = $signed(reg_memory[temp_in_instruction.rs1][31:0]);
    operand2 = $signed(reg_memory[temp_in_instruction.rs2][31:0]);
    if(operand2!=0)
    begin
      mul_temp = operand1 % operand2;
      reg_memory[temp_in_instruction.rd]  =  $signed(mul_temp[31:0]);
    end
    else
      reg_memory[temp_in_instruction.rd] = $signed(reg_memory[temp_in_instruction.rs1][31:0]);
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : remw_operation

//------REMUW_OPERATION------ //
function void riscv_ref_alu::remuw_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = (reg_memory[temp_in_instruction.rs1][31:0]);
    operand2 = (reg_memory[temp_in_instruction.rs2][31:0]);
    if(operand2!=0)
    begin
      mul_temp = operand1 % operand2;
      reg_memory[temp_in_instruction.rd]  =  $signed(mul_temp[31:0]);
    end
    else
      reg_memory[temp_in_instruction.rd] =$signed(reg_memory[temp_in_instruction.rs1][31:0]);
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : remuw_operation

//------------------------------------------------------------------I_TYPE_INSTRUCTIONS--------------------------------------------------------------------------//
//-----ADDI_OPERATION-------//
function void riscv_ref_alu::addi_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = $signed(temp_in_instruction.immediate);
    {carry,reg_memory[temp_in_instruction.rd]} = immediate + reg_memory[temp_in_instruction.rs1];
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : addi_operation

//-----MRET_OPERATION-------//
function void riscv_ref_alu::mret_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
    immediate = $signed(temp_in_instruction.immediate);
   // {carry,reg_memory[temp_in_instruction.rd]} = immediate + reg_memory[temp_in_instruction.rs1];
    program_counter = program_counter+4;
  end
endfunction : mret_operation




//-----SLLI_OPERATION-------//
function void riscv_ref_alu::slli_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = temp_in_instruction.immediate[5:0];
    reg_memory[temp_in_instruction.rd] =  reg_memory[temp_in_instruction.rs1] << immediate ;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : slli_operation

//-----SRLI_OPERATION-------//
function void riscv_ref_alu::srli_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
`ifdef ZILLA_64_BIT 
    immediate = temp_in_instruction.immediate[5:0];
`elsif ZILLA_32_BIT 
    immediate = temp_in_instruction.immediate[4:0];
`endif
    reg_memory[temp_in_instruction.rd] =  reg_memory[temp_in_instruction.rs1] >> immediate;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : srli_operation

//-----SRAI_OPERATION-------//
function void riscv_ref_alu::srai_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
  `ifdef ZILLA_64_BIT 
    immediate = temp_in_instruction.immediate[5:0];
  `elsif ZILLA_32_BIT 
    immediate = temp_in_instruction.immediate[4:0];
  `endif
    sign_temp_data = reg_memory[temp_in_instruction.rs1];
	  reg_memory[temp_in_instruction.rd] =  sign_temp_data >>> immediate;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : srai_operation

//-----ORI_OPERATION-------//
function void riscv_ref_alu::ori_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = $signed(temp_in_instruction.immediate);
    reg_memory[temp_in_instruction.rd] =  immediate | reg_memory[temp_in_instruction.rs1];
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : ori_operation

//-----ANDI_OPERATION-------//
function void riscv_ref_alu::andi_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = $signed(temp_in_instruction.immediate);
    reg_memory[temp_in_instruction.rd] =  immediate & reg_memory[temp_in_instruction.rs1];
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : andi_operation

//-----XORI_OPERATION-------//
function void riscv_ref_alu::xori_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = $signed(temp_in_instruction.immediate);
    reg_memory[temp_in_instruction.rd] =  immediate ^ reg_memory[temp_in_instruction.rs1];
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : xori_operation

//-----SLTI_OPERATION-------//
function void riscv_ref_alu::slti_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = $signed(temp_in_instruction.immediate);
    operand1 = $signed(reg_memory[temp_in_instruction.rs1]);
    reg_memory[temp_in_instruction.rd] = (operand1 < immediate); 
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : slti_operation

//-----SLTIU_OPERATION-------//
function void riscv_ref_alu::sltiu_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = $signed(temp_in_instruction.immediate);
    reg_memory[temp_in_instruction.rd] =  (reg_memory[temp_in_instruction.rs1] < $signed(immediate));
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : sltiu_operation
    
//-----ADDIW_OPERATION-------//
function void riscv_ref_alu::addiw_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = $signed(temp_in_instruction.immediate);
    {carry,temp} = reg_memory[temp_in_instruction.rs1][31:0] + immediate[31:0];
    reg_memory[temp_in_instruction.rd] =  {{32{temp[31]}},temp};
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : addiw_operation

//-----SLLIW_OPERATION-------//
function void riscv_ref_alu::slliw_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = temp_in_instruction.immediate[4:0];
    temp = reg_memory[temp_in_instruction.rs1][31:0] << immediate ;
    reg_memory[temp_in_instruction.rd] =  {{32{temp[31]}},temp};
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : slliw_operation
    
//-----SRLIW_OPERATION-------//
function void riscv_ref_alu::srliw_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = temp_in_instruction.immediate[4:0];
    temp = reg_memory[temp_in_instruction.rs1][31:0] >> immediate ;
    reg_memory[temp_in_instruction.rd] =  {{32{temp[31]}},temp};
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : srliw_operation
    
//-----SRAIW_OPERATION-------//
function void riscv_ref_alu::sraiw_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = temp_in_instruction.immediate[4:0];
	  sign_temp = reg_memory[temp_in_instruction.rs1][31:0];
    temp = sign_temp >>> immediate ;
    reg_memory[temp_in_instruction.rd] =  {{32{temp[31]}},temp};
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : sraiw_operation
 
//-----LB_OPERATION-------//
function void riscv_ref_alu::lb_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
    immediate = $signed(temp_in_instruction.immediate);
    read_address = reg_memory[temp_in_instruction.rs1]+immediate;
    reg_memory[temp_in_instruction.rd] = $signed(memory[read_address]); 
    program_counter = program_counter+4;
    `uvm_info("REF_ALU: LOAD_ADDR",$sformatf("read_address %h",read_address),UVM_MEDIUM)
  end
endfunction : lb_operation

//-----LH_OPERATION-------//
function void riscv_ref_alu::lh_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    immediate = $signed(temp_in_instruction.immediate);
    read_address = reg_memory[temp_in_instruction.rs1]+immediate;
    reg_memory[temp_in_instruction.rd] = $signed({memory[read_address+1],memory[read_address]}); 
    program_counter = program_counter+4;
    `uvm_info("REF_ALU: LOAD_ADDR",$sformatf("read_address %h",read_address),UVM_MEDIUM)
  end
endfunction : lh_operation

//-----LW_OPERATION-------//
function void riscv_ref_alu::lw_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
    immediate = $signed(temp_in_instruction.immediate);
    read_address = reg_memory[temp_in_instruction.rs1]+immediate;
    reg_memory[temp_in_instruction.rd] = $signed({memory[read_address+3],memory[read_address+2],memory[read_address+1],memory[read_address]}); 
    program_counter = program_counter+4;
    `uvm_info("REF_ALU: LOAD_ADDR",$sformatf("read_address %h",read_address),UVM_MEDIUM)
  end
endfunction : lw_operation

//-----LD_OPERATION-------//
function void riscv_ref_alu::ld_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
    immediate = $signed(temp_in_instruction.immediate);
    read_address = reg_memory[temp_in_instruction.rs1]+immediate;
    reg_memory[temp_in_instruction.rd] = {memory[read_address+7],memory[read_address+6],memory[read_address+5],memory[read_address+4],memory[read_address+3],memory[read_address+2],memory[read_address+1],memory[read_address]}; 
   // for(int i=0;i<8;i++)
   //   reg_memory[temp_in_instruction.rs2][(8*i)+:8] = memory[read_address+i]; 
    program_counter = program_counter+4;
    `uvm_info("REF_ALU: LOAD_ADDR",$sformatf("read_address %h",read_address),UVM_MEDIUM)
  end
endfunction : ld_operation

//-----LBU_OPERATION-------//
function void riscv_ref_alu::lbu_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
    immediate = $signed(temp_in_instruction.immediate);
    read_address = reg_memory[temp_in_instruction.rs1]+immediate;
    reg_memory[temp_in_instruction.rd] = $unsigned(memory[read_address]); 
    program_counter = program_counter+4;
    `uvm_info("REF_ALU: LOAD_ADDR",$sformatf("read_address %h",read_address),UVM_MEDIUM)
  end
endfunction : lbu_operation
    
//-----LHU_OPERATION-------//
function void riscv_ref_alu::lhu_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
    immediate = $signed(temp_in_instruction.immediate);
    read_address = reg_memory[temp_in_instruction.rs1]+immediate;
    reg_memory[temp_in_instruction.rd] = $unsigned({memory[read_address+1],memory[read_address]}); 
    program_counter = program_counter+4;
    `uvm_info("REF_ALU: LOAD_ADDR",$sformatf("read_address %h",read_address),UVM_MEDIUM)
  end
endfunction : lhu_operation

//-----LWU_OPERATION-------//
function void riscv_ref_alu::lwu_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
    immediate = $signed(temp_in_instruction.immediate);
    read_address = reg_memory[temp_in_instruction.rs1]+immediate;
    reg_memory[temp_in_instruction.rd] = $unsigned({memory[read_address+3],memory[read_address+2],memory[read_address+1],memory[read_address]}); 
    program_counter = program_counter+4;
    `uvm_info("REF_ALU: LOAD_ADDR",$sformatf("read_address %h",read_address),UVM_MEDIUM)
  end
endfunction : lwu_operation

//-----JALR_OPERATION-------//
function void riscv_ref_alu::jalr_operation(riscv_txn temp_in_instruction);
  begin
    immediate = $signed(temp_in_instruction.immediate);
    carry = 0;
    branch_enable = 1'b1;
    temp_pc =  reg_memory[temp_in_instruction.rs1] + temp_in_instruction.immediate;
    reg_memory[temp_in_instruction.rd] = program_counter + 4;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : jalr_operation 



//------------------------------------------------------------------S_TYPE_INSTRUCTIONS--------------------------------------------------------------------------//
//-----SB_OPERATION-------//
function void riscv_ref_alu::sb_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
    immediate = $signed(temp_in_instruction.immediate);
    write_address =  reg_memory[temp_in_instruction.rs1]+immediate;
    strobe = 8'b0000_0001;
    memory[write_address] = reg_memory[temp_in_instruction.rs2][7:0];
    program_counter = program_counter+4;
    `uvm_info("REF_ALU: WRITE_ADDR",$sformatf("write_address %h",write_address),UVM_MEDIUM)
  end
endfunction : sb_operation
    
//-----SH_OPERATION-------//
function void riscv_ref_alu::sh_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
    immediate = $signed(temp_in_instruction.immediate);
    write_address =  reg_memory[temp_in_instruction.rs1]+immediate;
    strobe = 8'b0000_0011;
    for(int i=0;i<2;i++)
      memory[write_address+i] = reg_memory[temp_in_instruction.rs2][(8*i)+:8];
    program_counter = program_counter+4;
    `uvm_info("REF_ALU: WRITE_ADDR",$sformatf("write_address %h",write_address),UVM_MEDIUM)
  end
endfunction : sh_operation
	  
//-----SW_OPERATION-------//
function void riscv_ref_alu::sw_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
    immediate = $signed(temp_in_instruction.immediate);
    write_address =  reg_memory[temp_in_instruction.rs1]+immediate;
    strobe = 8'b0000_1111;
    for(int i=0;i<4;i++)
      memory[write_address+i] = reg_memory[temp_in_instruction.rs2][(8*i)+:8];
    program_counter = program_counter+4;
    `uvm_info("REF_ALU: WRITE_ADDR",$sformatf("write_address %h",write_address),UVM_MEDIUM)
  end
endfunction : sw_operation
	  
//-----SD_OPERATION-------//
function void riscv_ref_alu::sd_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
    immediate = $signed(temp_in_instruction.immediate);
    write_address =  reg_memory[temp_in_instruction.rs1]+immediate;
    strobe = 8'b1111_1111;
    for(int i=0;i<8;i++)
      memory[write_address+i] = reg_memory[temp_in_instruction.rs2][(8*i)+:8];
    program_counter = program_counter+4;
    `uvm_info("REF_ALU: WRITE_ADDR",$sformatf("write_address %h",write_address),UVM_MEDIUM)
  end
endfunction : sd_operation

//------------------------------------------------------------------U_TYPE_INSTRUCTIONS--------------------------------------------------------------------------//
//-----AUIPC_OPERATION-------//
function void riscv_ref_alu::auipc_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = {{32{temp_in_instruction.immediate[31]}},temp_in_instruction.immediate};
    reg_memory[temp_in_instruction.rd] = program_counter + immediate;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0; 
    program_counter = program_counter+4;
  end
endfunction : auipc_operation

//-----LUI_OPERATION-------//	  
function void riscv_ref_alu::lui_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    immediate = $signed(temp_in_instruction.immediate);
    reg_memory[temp_in_instruction.rd] =  immediate;
    alu_out = reg_memory[temp_in_instruction.rd]; 
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : lui_operation

//------------------------------------------------------------------SB_TYPE_INSTRUCTIONS--------------------------------------------------------------------------//
//-----BEQ_OPERATION-------//
function void riscv_ref_alu::beq_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
    immediate = $signed(temp_in_instruction.immediate);
    if(reg_memory[temp_in_instruction.rs1]===reg_memory[temp_in_instruction.rs2])
    begin
      branch_enable = 1'b1;
      temp_pc = program_counter + temp_in_instruction.immediate[19:0];
    end
    program_counter = program_counter+4;
  end
endfunction : beq_operation

//-----BNE_OPERATION-------//
function void riscv_ref_alu::bne_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
    immediate = $signed(temp_in_instruction.immediate);
    if(reg_memory[temp_in_instruction.rs1]!=reg_memory[temp_in_instruction.rs2])
    begin
      branch_enable = 1'b1;
      temp_pc = program_counter + temp_in_instruction.immediate[19:0];
    end
    program_counter = program_counter+4;
  end
endfunction : bne_operation
    
//-----BLT_OPERATION-------//
function void riscv_ref_alu::blt_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
    operand1 = $signed(reg_memory[temp_in_instruction.rs1]);
    operand2 = $signed(reg_memory[temp_in_instruction.rs2]);
    immediate = $signed(temp_in_instruction.immediate);
    if(operand1<operand2)
    begin
      branch_enable = 1'b1;
      temp_pc = program_counter + temp_in_instruction.immediate[19:0];
    end
    program_counter = program_counter+4;
  end
endfunction : blt_operation

//-----BLTU_OPERATION-------//
function void riscv_ref_alu::bltu_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
    operand1 = reg_memory[temp_in_instruction.rs1];
    operand2 = reg_memory[temp_in_instruction.rs2];
    immediate = $signed(temp_in_instruction.immediate);
    if(reg_memory[temp_in_instruction.rs1]<reg_memory[temp_in_instruction.rs2])
    begin
      branch_enable = 1'b1;
      temp_pc = program_counter + temp_in_instruction.immediate[19:0];
    end
    program_counter = program_counter+4;
  end
endfunction : bltu_operation
    
//-----BGE_OPERATION-------//
function void riscv_ref_alu::bge_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
    operand1 = $signed(reg_memory[temp_in_instruction.rs1]);
    operand2 = $signed(reg_memory[temp_in_instruction.rs2]);
    immediate = $signed(temp_in_instruction.immediate);
    if(operand1>=operand2)
    begin
      branch_enable = 1'b1;
      temp_pc = program_counter + temp_in_instruction.immediate[19:0];
    end
    program_counter = program_counter+4;
  end
endfunction : bge_operation
    
//-----BGEU_OPERATION-------//
function void riscv_ref_alu::bgeu_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
    operand1 = reg_memory[temp_in_instruction.rs1];
    operand2 = reg_memory[temp_in_instruction.rs2];
    immediate = $signed(temp_in_instruction.immediate);
    if(reg_memory[temp_in_instruction.rs1]>=reg_memory[temp_in_instruction.rs2])
    begin
      branch_enable = 1'b1;
      temp_pc = program_counter + temp_in_instruction.immediate[19:0];
    end
    program_counter = program_counter+4;
  end
endfunction : bgeu_operation

//------------------------------------------------------------------UJ_TYPE_INSTRUCTIONS--------------------------------------------------------------------------//
//----/"JAL_OPERATION-------//
function void riscv_ref_alu::jal_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = $signed(temp_in_instruction.immediate);
    branch_enable = 1'b1;
    reg_memory[temp_in_instruction.rd] = program_counter + 4;        //PC + 4 : possible return addr  
    temp_pc = program_counter + temp_in_instruction.immediate[19:0]; // PC + imm : temp_pc
    alu_out = reg_memory[temp_in_instruction.rd]; //e4
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : jal_operation    

//---------------------INVALID INSTRUCTION--------------------------// 
function void riscv_ref_alu::invalid_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = $signed(temp_in_instruction.immediate);
    program_counter = program_counter+4;
    carry = 0;
    alu_out = 0;
    zero_flag = 0;
  end
endfunction : invalid_operation    

//-------------CUSTOM INSTRUCTIONS-------------//
//-------------ROL_OPERATION--------------//
function void riscv_ref_alu::rol_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
   
  `ifdef ZILLA_64_BIT 
    reg_memory[temp_in_instruction.rd] = {reg_memory[temp_in_instruction.rs1] << reg_memory[temp_in_instruction.rs2][5:0] | reg_memory[temp_in_instruction.rs1] >> (64 - reg_memory[temp_in_instruction.rs2][5:0])};
  `elsif ZILLA_32_BIT 
    reg_memory[temp_in_instruction.rd] = {reg_memory[temp_in_instruction.rs1] << reg_memory[temp_in_instruction.rs2][4:0] | reg_memory[temp_in_instruction.rs1] >> (32 - reg_memory[temp_in_instruction.rs2][4:0])};
  `endif
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : rol_operation  

//-------------ROR_OPERATION--------------//
function void riscv_ref_alu::ror_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
  `ifdef ZILLA_64_BIT 
    reg_memory[temp_in_instruction.rd] = {reg_memory[temp_in_instruction.rs1] >> reg_memory[temp_in_instruction.rs2][5:0] | reg_memory[temp_in_instruction.rs1] << (64 - reg_memory[temp_in_instruction.rs2][5:0])};
  `elsif ZILLA_32_BIT 
    reg_memory[temp_in_instruction.rd] = {reg_memory[temp_in_instruction.rs1] >> reg_memory[temp_in_instruction.rs2][4:0] | reg_memory[temp_in_instruction.rs1] << (32 - reg_memory[temp_in_instruction.rs2][4:0])};
  `endif
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : ror_operation  

//------------ROLI_OPERATION-------------//
function void riscv_ref_alu::roli_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = temp_in_instruction.immediate[5:0];
  `ifdef ZILLA_64_BIT 
    reg_memory[temp_in_instruction.rd] = {reg_memory[temp_in_instruction.rs1] << immediate[5:0] | reg_memory[temp_in_instruction.rs1] >>(64 - immediate[5:0])};
  `elsif ZILLA_32_BIT 
    reg_memory[temp_in_instruction.rd] = {reg_memory[temp_in_instruction.rs1] << immediate[4:0] | reg_memory[temp_in_instruction.rs1] >>(32 - immediate[4:0])};
  `endif
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : roli_operation

//------------RORI_OPERATION-------------//
function void riscv_ref_alu::rori_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = temp_in_instruction.immediate[5:0];
  `ifdef ZILLA_64_BIT 
    reg_memory[temp_in_instruction.rd] = {reg_memory[temp_in_instruction.rs1] >> immediate[5:0] | reg_memory[temp_in_instruction.rs1] << (64 - immediate[5:0])};;
  `elsif ZILLA_32_BIT 
    reg_memory[temp_in_instruction.rd] = {reg_memory[temp_in_instruction.rs1] >> immediate[4:0] | reg_memory[temp_in_instruction.rs1] << (32 - immediate[4:0])};;
  `endif
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : rori_operation

//-----MVIR_OPERATION-------//
function void riscv_ref_alu::mvir_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = $signed(temp_in_instruction.immediate[31:12]);    // Subject to change
    reg_memory[temp_in_instruction.rd] = (immediate);
      alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0; 
    program_counter = program_counter+4;
  end
endfunction : mvir_operation

//-----MVIRU_OPERATION-------//
function void riscv_ref_alu::mviru_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    immediate = (temp_in_instruction.immediate[31:12]);          // Subject to change
    reg_memory[temp_in_instruction.rd] = immediate;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0; 
    program_counter = program_counter+4;
  end
endfunction : mviru_operation

//-----CGT_OPERATION-------//
function void riscv_ref_alu::cgt_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = $signed(reg_memory[temp_in_instruction.rs1]);
    operand2 = $signed(reg_memory[temp_in_instruction.rs2]);
    reg_memory[temp_in_instruction.rd] = operand1>operand2? 64'd1:64'd0;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : cgt_operation

//-----CGTE_OPERATION-------//
function void riscv_ref_alu::cgte_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = $signed(reg_memory[temp_in_instruction.rs1]);
    operand2 = $signed(reg_memory[temp_in_instruction.rs2]);
    reg_memory[temp_in_instruction.rd] = operand1>=operand2? 64'd1:64'd0;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : cgte_operation

//-----CGTU_OPERATION-------//
function void riscv_ref_alu::cgtu_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = reg_memory[temp_in_instruction.rs1];
    operand2 = reg_memory[temp_in_instruction.rs2];
    reg_memory[temp_in_instruction.rd] = operand1>operand2? 64'd1:64'd0;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : cgtu_operation

//-----CGTEU_OPERATION-------//
function void riscv_ref_alu::cgteu_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = reg_memory[temp_in_instruction.rs1];
    operand2 = reg_memory[temp_in_instruction.rs2];
    reg_memory[temp_in_instruction.rd] = operand1>=operand2? 64'd1:64'd0;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : cgteu_operation

//-----CLT_OPERATION-------//
function void riscv_ref_alu::clt_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = $signed(reg_memory[temp_in_instruction.rs1]);
    operand2 = $signed(reg_memory[temp_in_instruction.rs2]);
    reg_memory[temp_in_instruction.rd] = operand1<operand2? 64'd1:64'd0;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : clt_operation

//-----CLTE_OPERATION-------//
function void riscv_ref_alu::clte_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = $signed(reg_memory[temp_in_instruction.rs1]);
    operand2 = $signed(reg_memory[temp_in_instruction.rs2]);
    reg_memory[temp_in_instruction.rd] = operand1<=operand2? 64'd1:64'd0;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : clte_operation

//-----CLTU_OPERATION-------//
function void riscv_ref_alu::cltu_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = reg_memory[temp_in_instruction.rs1];
    operand2 = reg_memory[temp_in_instruction.rs2];
    reg_memory[temp_in_instruction.rd] = operand1<operand2? 64'd1:64'd0;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : cltu_operation

//-----CLTEU_OPERATION-------//
function void riscv_ref_alu::clteu_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = reg_memory[temp_in_instruction.rs1];
    operand2 = reg_memory[temp_in_instruction.rs2];
    reg_memory[temp_in_instruction.rd] = operand1<=operand2? 64'd1:64'd0;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : clteu_operation

//-----CEQ_OPERATION-------//
function void riscv_ref_alu::ceq_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = reg_memory[temp_in_instruction.rs1];
    operand2 = reg_memory[temp_in_instruction.rs2];
    reg_memory[temp_in_instruction.rd] = operand1==operand2? 64'd1:64'd0;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : ceq_operation

//-----CNE_OPERATION-------//
function void riscv_ref_alu::cne_operation(riscv_txn temp_in_instruction);
  begin
    carry = 0;
    operand1 = reg_memory[temp_in_instruction.rs1];
    operand2 = reg_memory[temp_in_instruction.rs2];
    reg_memory[temp_in_instruction.rd] = operand1!=operand2? 64'd1:64'd0;
    alu_out = reg_memory[temp_in_instruction.rd];
    zero_flag = (alu_out==0)?1'b1:1'b0;
    program_counter = program_counter+4;
  end
endfunction : cne_operation


//------------------------------------------------------------------CSR_TYPE_INSTRUCTIONS--------------------------------------------------------------------------//
//Fields information 
//WPRI : Reserved write preserve values , read ignore values :: Some fields are reserved for future , 
//        software should ignore the values read from these fields.  And the values in these fields should be preserved .
//WLRL : Write/Read only legal values : Software should not write anything other than legal values to such field
//       Even if software tries to write illegal values , read should be legal values.
//WARL : Allow any value to be written , but read legal. 

// CSR registers :
// misa - Read only -    : 0x301 :: [63:62]: 10    :: WARL , return 0 for timebeing. 
//                       : Bit : 63-62 : WARL , ...(WLRL) , [25-0] - WARL

// mvendorid - Read only : 0xF11 :: Reset 0 
// marchid -  Read only  : 0xF12 :: Reset 0         
// mimpid  - Read only   : 0xF13 :: Reset 0
// mhartid - Read only   : 0xF14 :: Reset 0

// Read writable
// mstatus -0x300 - [2:0],[6:4],[10:8],[63:13]=0  : WARL : Legal : 0
//                   [3,7] : mie- set/clear, mpie , [12:11]:2'b11 - for machine mode.

// mcause  -0x342 - [23:16] : previous IL (from mintstatus), 30 : 1 minhv , 29:28 : mpp : 11 , mpie : 27
//                  [11:0] : Current I/E ID ,[63] :I/E     :: WLRL - Write Legal , Read legal for specified fields. 
//                  Remaining fields : Reserved - preset 0 :: WPRI 

// mintstatus-0xFC0- [7:0] valid , rest : 0 
// mtvec   -0x305 - [1:0] - 2'b01 : Vectored mode2'b01 , rest :R/W    :: All field WARL .
          // 64'b00000000000000000000000000000000 ;       
// mepc    -0x341 - [1:0] - 2'b00 : 32 bit aligned.    :: Upper bits : WARL - 0's for upper 44 bits , Last 20 bits : WLRL       
// mie     -0x304 -  11,7,3 : MEIE , MTIP, MSIP , rest 0 (WARL)     
// mip     -0x344 -  11,7,3 : MEIP , MTIP, MSIP , rest 0 (WARL)
// mtval - -0x343 : Exception specific info stored in it . Misaligned address , faulting instruction . - WLRL

// mscratch - 0x340:  hold a pointer to a machine-mode hart-local context space and swapped with a user register upon entry to an M-mode trap handler.
// mcounterinhibit : 0 in : 
//                   Bit 0 : mcycle , Bit 2 : minstret ,
//                   Bit 3-31 :  : mhpmcounter 3 to 31 resp.

// mcycle    : hart's clock cycle : 0xB00 
// minstret  : instructions retired : 0xB02  
// mhpmcounter3  to  mhpmcounter31         
        
// mhpmevent3 to     mhpmevent31 - should be set : to increment the counters.

//mzicbase : 0xBC0 holds the base address for zic memory map. - mask of 0x1FFFF 



function void riscv_ref_alu::csrrw_operation(riscv_txn temp_probe_csr , riscv_txn temp_in_instruction);
  begin
    alu_out = 0;
    csr_addr = (temp_probe_csr.csr_addr);

    if(temp_in_instruction.operation == CSRRW)
    begin
      reg_memory[temp_in_instruction.rd]= temp_probe_csr.csr_write_data; //Storing content of RS1. Not reqd in immediate CSRRWI
	end
	if(temp_in_instruction.operation == CSRRWI)
    begin
      temp_in_instruction.rs1 = temp_probe_csr.csr_write_data;
    end

 	//Storing CSR write data - into RS1 - Used for masking the content further.
    temp_probe_csr.temp_csr_rs1_data =  temp_probe_csr.csr_write_data;
        
		
    //CSR memory - initialize certain hardwired bits and as per interrupt/exception occurence 
	//Initializing or Presetting certain register content - mcause ,mtvec , mintstatus , mstatus , mepc
	csr_memory[12'h342][30:28] = 3'b111; //mcause
	csr_memory[12'h305][1:0]   = 2'b01;  //mtvec
    csr_memory[12'h300][12:11] = 2'b11; //Mstatus
		
	if(csr_addr == 12'hBC0)//mzicbase register - Base address : 0x11000 for zic memory map 
    begin
      if(init_zicbase==0 )
      begin  
       csr_memory[12'hBC0]	=  64'h11000;//initial value
       init_zicbase =1;
      end  
	end

    //First mycle updation - needs to be corrected for 5 stages of pipeline  , plus one Initial increment before PC 0x100    
     if(mcycle_correction == 0)
     begin
       csr_memory[12'hB00] +=6;  
       mcycle_correction = 1;
     end

    // minstret  : instructions retired : 0xB02 - same as mcycle 
    if(minstret_correction == 0)
    begin
      csr_memory[12'hB02] +=6;  
      minstret_correction = 1;
    end
       
   //Read from CSR register - previous value. Stored it in  - rd and temp_csr_read_data.
    reg_memory[temp_in_instruction.rd] = csr_memory[csr_addr]; 
    //Used to mask the data read from registers as per the field type - WPRI, WLRL, WARL
    temp_probe_csr.temp_csr_read_data =  csr_memory[csr_addr] ; 

    // //No mask : RS1_masked_data is same as rs1_data 
    temp_probe_csr.temp_csr_rs1_masked_data =temp_probe_csr.temp_csr_rs1_data;  //No mask
	// Updation of CSR registers - Based on rs1
    // also mask RS1 as per the register fields , like WPRI , WLRL and WARL : for ref_model purpose
   
    if(csr_addr == 12'h300) //Mstatus register
      begin
        //Masked RS1 for comparison with ref_model value to be read from CSR register
        temp_probe_csr.temp_csr_rs1_masked_data = 64'h0000_0000_0000_1888 & temp_probe_csr.temp_csr_rs1_data;
      if(temp_probe_csr.csr_write_en) 
        csr_memory[csr_addr] = temp_probe_csr.temp_csr_rs1_masked_data;
      end

    if(csr_addr == 12'h340) //mscratch register
      begin
        if(temp_probe_csr.csr_write_en) 
            csr_memory[csr_addr] =  temp_probe_csr.temp_csr_rs1_masked_data;  //No mask      
     end

    if(csr_addr == 12'hFC0)  //mintstatus register - mil , uil , sil : uil and sil : are preset to 0.    
        begin
        temp_probe_csr.temp_csr_rs1_masked_data = 64'h0000_0000_0000_00FF &  temp_probe_csr.temp_csr_rs1_data;
        if(temp_probe_csr.csr_write_en)
          csr_memory[csr_addr] =  temp_probe_csr.temp_csr_rs1_masked_data;
     end
   
    if(csr_addr == 12'h342)  //mcause register
    begin
      temp_probe_csr.temp_csr_rs1_masked_data = 64'h8000_0000_78FF_0FFF &  temp_probe_csr.temp_csr_rs1_data;
      if(temp_probe_csr.csr_write_en) //at negedge of interrupt valid , and posedge of mie_clear
        csr_memory[csr_addr] = temp_probe_csr.temp_csr_rs1_masked_data; 

    end
	
    if(csr_addr == 12'h305)//mtvec register
      begin
       if(temp_probe_csr.csr_write_en)
         csr_memory[csr_addr] =   temp_probe_csr.temp_csr_rs1_masked_data ;  //No mask
      end

    if(csr_addr == 12'hBC0)//mzicbase register - Base address : 0x11000 for zic memory map 
     begin  
     if(temp_probe_csr.csr_write_en)
         csr_memory[csr_addr] =   temp_probe_csr.temp_csr_rs1_masked_data ;    //No mask  
    end

    if(csr_addr == 12'h341) //mepc register
      begin
      temp_probe_csr.temp_csr_rs1_masked_data = 64'hFFFF_FFFF_FFFF_FFFF & temp_probe_csr.temp_csr_rs1_data; //20 bits 
      if(temp_probe_csr.csr_write_en)
         csr_memory[csr_addr] =  temp_probe_csr.temp_csr_rs1_masked_data;
      end

     if(csr_addr == 12'h304 || csr_addr == 12'h344)  //Mie register
       begin
      // mie     -0x304 -  11,7,3 : MEIE , MTIP, MSIP , rest 0 
      // mip     -0x344 -  11,7,3 : MEIP , MTIP, MSIP
        temp_probe_csr.temp_csr_rs1_masked_data  =  64'h0000_0000_0000_0888 &  temp_probe_csr.temp_csr_rs1_data;
        if(temp_probe_csr.csr_write_en)
          csr_memory[csr_addr] = temp_probe_csr.temp_csr_rs1_masked_data  ;
      end

    if(csr_addr == 12'h343)   //mtval register
     begin
	 if(temp_probe_csr.csr_write_en)
        csr_memory[csr_addr] =  temp_probe_csr.temp_csr_rs1_masked_data; //No mask
     end 

   if(csr_addr == 12'h320) //counterinhibit register
      begin
       if(temp_probe_csr.csr_write_en)
          csr_memory[csr_addr] =  temp_probe_csr.temp_csr_rs1_masked_data;   //No mask    
      end

    
     // mcycle    : hart's clock cycle : 0xB00 
     if(csr_addr == 12'hB00 && temp_probe_csr.csr_write_en)
       begin
         csr_memory[csr_addr] =  temp_probe_csr.temp_csr_rs1_masked_data; //No mask
 
       end
     else if (csr_memory[12'h320][0]==0) 
         begin
           csr_memory[12'hB00] +=1;   
         end

   
     //minstret
     if(csr_addr == 12'hB02 && temp_probe_csr.csr_write_en)
          begin
          csr_memory[csr_addr] = temp_probe_csr.temp_csr_rs1_masked_data; //No mask
          end
      else if (csr_memory[12'h320][2]==0 )
          begin
           csr_memory[12'hB02] +=1;
           end


      // mhpmcounter3  to  mhpmcounter31  
      foreach(counter_address[i])  //csr: 4 ,  3,4,5
      begin
        if(csr_addr==counter_address[i] && temp_probe_csr.csr_write_en)	
        begin         
           csr_memory[csr_addr] = temp_probe_csr.temp_csr_rs1_masked_data;  //No mask
     	 end
          
         else if (!csr_memory[12'h320][i+3] && csr_memory[event_address[i]]!=0) 
           //Check : counterinhibit and event register.
           begin
             csr_memory[counter_address[i]]+= 1;
           end
        //$display("counter : %d , value = 0x%0h",i+3,csr_memory[counter_address[i]] );
       end

   // mhpmevent3 to     mhpmevent31 - should be set : to increment the counters.
       foreach(event_address[i])
       begin
        if(csr_addr==event_address[i] && temp_probe_csr.csr_write_en)	
        begin
            csr_memory[csr_addr] = temp_probe_csr.temp_csr_rs1_masked_data;  //No mask
         end
       end
      
    // Reading - data updated by RS1 . 
    temp_probe_csr.final_csr_read_data  = csr_memory[csr_addr];
    program_counter = program_counter+4;
  end
endfunction : csrrw_operation



//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////-----CSRRS_OPERATION-------/////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////

 // PREVIOUS READ VALUE NEEDS TO BE OR-ed  WITH RS1 VALUE. 

function void riscv_ref_alu::csrrs_operation(riscv_txn temp_probe_csr , riscv_txn temp_in_instruction);
  begin
    alu_out = 0;
    csr_addr = (temp_probe_csr.csr_addr);
    if(temp_in_instruction.operation == CSRRS) 
    begin
    reg_memory[temp_in_instruction.rs1] = temp_probe_csr.csr_write_data;
    end
    if(temp_in_instruction.operation == CSRRSI)
    begin
      temp_in_instruction.rs1 = temp_probe_csr.csr_write_data; 
    end
 	
   	temp_probe_csr.temp_csr_rs1_data = temp_probe_csr.csr_write_data;    //Storing CSR data - into RS1

    //CSR memory - initialize certain hardwired bits and as per interrupt/exception occurence 
	//Initializing or Presetting certain register content - mcause ,mtvec , mintstatus , mstatus , mepc
	csr_memory[12'h342][30:28] = 3'b111; //mcause
	csr_memory[12'h305][1:0]   = 2'b01;  //mtvec
    csr_memory[12'h300][12:11] = 2'b11; //Mstatus
		
	if(csr_addr == 12'hBC0)//mzicbase register - Base address : 0x11000 for zic memory map 
    begin
      if(init_zicbase==0 )
      begin  
       csr_memory[12'hBC0]	=  64'h11000;//initial value
       init_zicbase =1;
      end  
	end

   
    //Read from CSR register - previous value. Stored it in temp_csr_read_data.
    reg_memory[temp_in_instruction.rd] = csr_memory[csr_addr];
    temp_probe_csr.temp_csr_read_data =  csr_memory[csr_addr];
    
    
    // Updation of CSR registers - Based on rs1
    // also mask RS1 as per the register fields , like WPRI , WLRL and WARL : for ref_model purpose

    if(csr_addr == 12'h300) //Mstatus register
      begin
        //Masked RS1 for comparison with ref_model value to be read from CSR register
        temp_probe_csr.temp_csr_rs1_masked_data =( 64'h0000_0000_0000_1888 & temp_probe_csr.temp_csr_rs1_data ) | temp_probe_csr.temp_csr_read_data;
      end

   if(csr_addr == 12'h340) //mscratch register
      begin
        temp_probe_csr.temp_csr_rs1_masked_data = temp_probe_csr.temp_csr_rs1_data | temp_probe_csr.temp_csr_read_data;
     end

    if(csr_addr == 12'h342) //mcause register
      begin
      temp_probe_csr.temp_csr_rs1_masked_data = (64'h8000_0000_78FF_0FFF & temp_probe_csr.temp_csr_rs1_data ) | temp_probe_csr.temp_csr_read_data;
      end
	
    if(csr_addr == 12'h305) //mtvec register
      begin
       temp_probe_csr.temp_csr_rs1_masked_data = temp_probe_csr.temp_csr_rs1_data | temp_probe_csr.temp_csr_read_data;
      end

    if(csr_addr == 12'h304 || csr_addr == 12'h344)  //Mie register
       begin
        temp_probe_csr.temp_csr_rs1_masked_data  =  (64'h0000_0000_0000_0888 & temp_probe_csr.temp_csr_rs1_data) | temp_probe_csr.temp_csr_read_data;
      end

   if(csr_addr == 12'h320) //counterinhibit register
    begin
      temp_probe_csr.temp_csr_rs1_masked_data = temp_probe_csr.temp_csr_rs1_data | temp_probe_csr.temp_csr_read_data;
      // mcounterinhibit : 0 in : Bit 0 : mcycle , Bit 2 : minstret ,   Bit 3-31 :  : mhpmcounter 3 to 31 respectively.
    end

    //mycle
    if (csr_memory[12'h320][0]==0) 
         begin
           csr_memory[12'hB00] +=1;   
         end

    //minstret
    if (csr_memory[12'h320][2]==0 )
    begin
      csr_memory[12'hB02] +=1;
    end

    // mhpmcounter3  to  mhpmcounter31  
    foreach(counter_address[i])  //csr: 4 ,  3,4,5
    begin
      if (!csr_memory[12'h320][i+3] && csr_memory[event_address[i]]!=0) 
       //Check : counterinhibit and event register.
       begin
         csr_memory[counter_address[i]]+= 1;
       end
        //$display("counter : %d , value = 0x%0h",i+3,csr_memory[counter_address[i]] );
    end
	
    
    if(temp_probe_csr.csr_set_en)
          csr_memory[csr_addr] = temp_probe_csr.temp_csr_rs1_masked_data ;

    // Reading - data updated by RS1 . 
    temp_probe_csr.final_csr_read_data  = csr_memory[csr_addr];
    program_counter = program_counter+4;
  end  
endfunction : csrrs_operation
 
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////-----CSRRC_OPERATION-------/////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////


function void riscv_ref_alu::csrrc_operation(riscv_txn temp_probe_csr , riscv_txn temp_in_instruction);
  begin
    alu_out = 0;
    csr_addr = (temp_probe_csr.csr_addr);
	if(temp_in_instruction.operation == CSRRC) 
    begin
    reg_memory[temp_in_instruction.rs1] = temp_probe_csr.csr_write_data;
    end
    if(temp_in_instruction.operation == CSRRCI)
    begin
     temp_in_instruction.rs1  = temp_probe_csr.csr_write_data;    //Storing CSR data - into RS1
    end

    temp_probe_csr.temp_csr_rs1_data = temp_probe_csr.csr_write_data;    //Storing CSR data - into RS1

	
    //CSR memory - initialize certain hardwired bits and as per interrupt/exception occurence 
	//Initializing or Presetting certain register content - mcause ,mtvec , mintstatus , mstatus , mepc
	csr_memory[12'h342][30:28] = 3'b111; //mcause
	csr_memory[12'h305][1:0]   = 2'b01;  //mtvec
    csr_memory[12'h300][12:11] = 2'b11; //Mstatus
		
	if(csr_addr == 12'hBC0)//mzicbase register - Base address : 0x11000 for zic memory map 
    begin
      if(init_zicbase==0 )
      begin  
       csr_memory[12'hBC0]	=  64'h11000;//initial value
       init_zicbase =1;
      end  
	end
  
    //Read from CSR register - previous value. Stored it in temp_csr_read_data.
    reg_memory[temp_in_instruction.rd] = csr_memory[csr_addr];
    temp_probe_csr.temp_csr_read_data =  csr_memory[csr_addr];
    //Mask for CSRRS  : Read data is OR-ed with new RS1 data 
    
    // Updation of CSR registers - Based on rs1
    // also mask RS1 as per the register fields , like WPRI , WLRL and WARL : for ref_model purpose
   //mscratch register
   if(csr_addr == 12'h340) 
      begin
        temp_probe_csr.temp_csr_rs1_masked_data = (~temp_probe_csr.temp_csr_rs1_data) &(temp_probe_csr.temp_csr_read_data); 
     end
   
    //Interrupt related registers. 
    if(csr_addr == 12'h300) //Mstatus register
      begin
        //Masked RS1 for comparison with ref_model value to be read from CSR register
        temp_probe_csr.temp_csr_rs1_masked_data = (~(64'h0000_0000_0000_1888 & temp_probe_csr.temp_csr_rs1_data))
                                                   &(temp_probe_csr.temp_csr_read_data);     
    end
 
    if(csr_addr == 12'h342)    //mcause register
      begin
      temp_probe_csr.temp_csr_rs1_masked_data =(~(64'h8000_0000_78FF_0FFF & temp_probe_csr.temp_csr_rs1_data))&
                                                  (temp_probe_csr.temp_csr_read_data);
    end  
    
    if(csr_addr == 12'h305) //mtvec register 
      begin
       temp_probe_csr.temp_csr_rs1_masked_data = (~temp_probe_csr.temp_csr_rs1_data)& temp_probe_csr.temp_csr_read_data;
      end

     if(csr_addr == 12'h304 || csr_addr == 12'h344) //Mie & MIP register
       begin 
         temp_probe_csr.temp_csr_rs1_masked_data  = (~ (64'h0000_0000_0000_0888 & temp_probe_csr.temp_csr_rs1_data) )   
                                                     &(temp_probe_csr.temp_csr_read_data);
       end
    
    if(csr_addr == 12'h320) //counterinhibit register
      begin
      temp_probe_csr.temp_csr_rs1_masked_data =(~temp_probe_csr.temp_csr_rs1_data) &(temp_probe_csr.temp_csr_read_data);
      end

     //mycle
    if (csr_memory[12'h320][0]==0) 
    begin
      csr_memory[12'hB00] +=1;   
    end
    
    //minstret
    if (csr_memory[12'h320][2]==0 )
    begin
      csr_memory[12'hB02] +=1;
    end


    // mhpmcounter3  to  mhpmcounter31  
    foreach(counter_address[i])  //csr: 4 ,  3,4,5
    begin
      if (!csr_memory[12'h320][i+3] && csr_memory[event_address[i]]!=0) 
        //Check : counterinhibit and event register.
        begin
         csr_memory[counter_address[i]]+= 1;
        end
       // $display("counter : %d , value = 0x%0h",i+3,csr_memory[counter_address[i]] );
    end
	
    if(temp_probe_csr.csr_clear_en)
    begin
     csr_memory[csr_addr] = temp_probe_csr.temp_csr_rs1_masked_data ;
    end    
    // Reading - data updated by RS1 . 
    temp_probe_csr.final_csr_read_data  = csr_memory[csr_addr];
    program_counter = program_counter + 4;
  end
endfunction : csrrc_operation

//interrupt operation 
function void riscv_ref_alu::trap_entry(riscv_txn temp_probe_interrupt , riscv_txn temp_in_instruction);
  begin
     if(temp_probe_interrupt.interrupt_valid)  
        begin
         temp_trap   = 1;
         $display("interrupt_valid %d", temp_trap);
         // this will be previous level and priority , gets updated on mie_clear , but we need prev_level_priority in mcause
        end 
     if(temp_probe_interrupt.exception_valid)
        begin
          temp_exception_id = temp_probe_interrupt.exception_code ;
          temp_exception = 1;
        end
     if(temp_probe_interrupt.mie_clear && temp_trap==1)
       begin
         int_cnt = int_cnt + 1;
         $display("int_cnt  %d", int_cnt);

         interrupt_index = int_cnt-1;     

         temp_trap =0;
         temp_interrupt = 1;
         
         mtvec_base = temp_probe_interrupt.csr_mtvec[21:2] ;
          
         //mstatus update ,mstatus(mie pin 8)
         // mstatus    :  64'h0000_0000_0000_1800  - 300
         csr_memory[12'h300  ] = 64'h0000_0000_0000_1800; // as mie_clear is HIGH - 3rd bit low  , 7th bit for mpie
             
       end

       //Exception related Handling - mtval updation and mcause updation - ID, prev IL as 0 , 63rd : 0       -TBD
  end
endfunction : trap_entry


function void riscv_ref_alu::trap_exit(riscv_txn temp_probe_interrupt , riscv_txn temp_in_instruction);
  begin
     //return - mret_valid
     if(temp_probe_interrupt.mret_valid) 
       begin
         $display("return active");
         temp_ret = 1;
       end
     if(temp_probe_interrupt.mie_set && temp_ret ==1)
       begin
          // mret_valid=new[int_cnt](mret_valid);
          temp_ret = 0;
          temp_return = 1;
          
          prev_lvl_priority = temp_probe_interrupt.interrupt_active_level_priority;  // will get value from mcause
          temp_active_lvl_priority = 0;
          //mintstatus update
          csr_memory[12'hFC0  ] = 64'h0000_0000_0000_00FF & temp_active_lvl_priority ; //present level & priority
           //mstatus update 
           csr_memory[12'h300  ] = 64'h0000_0000_0000_1808; // as mie_set is HIGH - 3rd bit HIGH  , 7th bit for mpie

           return_pc =  interrupted_pc ;
           $display("return_pc :0x%0h", return_pc);
       end 
     end
  endfunction : trap_exit


function void riscv_ref_alu::zic_operation(riscv_txn temp_probe_zic , riscv_txn temp_in_instruction);
  begin
  if(temp_probe_zic.interrupt_valid && (temp_probe_zic.ext_int0_i  ||  temp_probe_zic.ext_int1_i  ||	temp_probe_zic.ext_int2_i  ||   temp_probe_zic.ext_int3_i  ||  temp_probe_zic.ext_int4_i  ||   temp_probe_zic.ext_int5_i  ||				          
	   temp_probe_zic.ext_int6_i  ||  temp_probe_zic.ext_int7_i  ||	temp_probe_zic.ext_int8_i  || temp_probe_zic.ext_int9_i  ||  temp_probe_zic.ext_int10_i ||	temp_probe_zic.ext_int11_i  ||				            
	   temp_probe_zic.ext_int12_i  || temp_probe_zic.ext_int13_i  ||	 temp_probe_zic.ext_int14_i  ||temp_probe_zic.ext_int15_i  || temp_probe_zic.ext_int16_i  ||	 temp_probe_zic.ext_int17_i  ||				            
	   temp_probe_zic.ext_int18_i  ||	temp_probe_zic.ext_int19_i  ||	 temp_probe_zic.ext_int20_i  || temp_probe_zic.ext_int21_i  ||	temp_probe_zic.ext_int22_i  ||  temp_probe_zic.ext_int23_i  ||				            
	   temp_probe_zic.ext_int24_i  ||  temp_probe_zic.ext_int25_i  ||  temp_probe_zic.ext_int26_i  || temp_probe_zic.ext_int27_i  ||	 temp_probe_zic.ext_int28_i || temp_probe_zic.ext_int29_i  ||				            
	   temp_probe_zic.ext_int30_i  ||	temp_probe_zic.ext_int31_i  ||	 temp_probe_zic.ext_int32_i  ||temp_probe_zic.ext_int33_i  ||	 temp_probe_zic.ext_int34_i ||  temp_probe_zic.ext_int35_i  ||				            
	   temp_probe_zic.ext_int36_i  ||	 temp_probe_zic.ext_int37_i || temp_probe_zic.ext_int38_i  ||	  temp_probe_zic.ext_int39_i  ||	temp_probe_zic.ext_int40_i  ||	 temp_probe_zic.ext_int41_i  ||				           
	   temp_probe_zic.ext_int42_i  ||	temp_probe_zic.ext_int43_i  ||	 temp_probe_zic.ext_int44_i  ||temp_probe_zic.ext_int45_i  ||	temp_probe_zic.ext_int46_i )
      )
  begin
    //pending interrupts ::  global_int_enable(be default : 0xffff_ffff_ffff) * id_bits(by default : all 1's) * ext_interrupt_pin(when interrupt is asserted)
    pending_bit[0]  = temp_probe_zic.global_int_enable_bit[0]  *id_bits[0]  * temp_probe_zic.ext_int0_i;
    pending_bit[1]  = temp_probe_zic.global_int_enable_bit[1]  *id_bits[1]  * temp_probe_zic.ext_int1_i;
    pending_bit[2]  = temp_probe_zic.global_int_enable_bit[2]  *id_bits[2]  * temp_probe_zic.ext_int2_i;
    pending_bit[3]  = temp_probe_zic.global_int_enable_bit[3]  *id_bits[3]  * temp_probe_zic.ext_int3_i;
    pending_bit[4]  = temp_probe_zic.global_int_enable_bit[4]  *id_bits[4]  * temp_probe_zic.ext_int4_i;
    pending_bit[5]  = temp_probe_zic.global_int_enable_bit[5]  *id_bits[5]  * temp_probe_zic.ext_int5_i;
    pending_bit[6]  = temp_probe_zic.global_int_enable_bit[6]  *id_bits[6]  * temp_probe_zic.ext_int6_i;
    pending_bit[7]  = temp_probe_zic.global_int_enable_bit[7]  *id_bits[7]  * temp_probe_zic.ext_int7_i;
    pending_bit[8]  = temp_probe_zic.global_int_enable_bit[8]  *id_bits[8]  * temp_probe_zic.ext_int8_i;
    pending_bit[9]  = temp_probe_zic.global_int_enable_bit[9]  *id_bits[9]  * temp_probe_zic.ext_int9_i;
    pending_bit[10] = temp_probe_zic.global_int_enable_bit[10] *id_bits[10] * temp_probe_zic.ext_int10_i;
    pending_bit[11] = temp_probe_zic.global_int_enable_bit[11] *id_bits[11] * temp_probe_zic.ext_int11_i;
    pending_bit[12] = temp_probe_zic.global_int_enable_bit[12] *id_bits[12] * temp_probe_zic.ext_int12_i;
    pending_bit[13] = temp_probe_zic.global_int_enable_bit[13] *id_bits[13] * temp_probe_zic.ext_int13_i;
    pending_bit[14] = temp_probe_zic.global_int_enable_bit[14] *id_bits[14] * temp_probe_zic.ext_int14_i;
    pending_bit[15] = temp_probe_zic.global_int_enable_bit[15] *id_bits[15] * temp_probe_zic.ext_int15_i;
    pending_bit[16] = temp_probe_zic.global_int_enable_bit[16] *id_bits[16] * temp_probe_zic.ext_int16_i;
    pending_bit[17] = temp_probe_zic.global_int_enable_bit[17] *id_bits[17] * temp_probe_zic.ext_int17_i;
    pending_bit[18] = temp_probe_zic.global_int_enable_bit[18] *id_bits[18] * temp_probe_zic.ext_int18_i;
    pending_bit[19] = temp_probe_zic.global_int_enable_bit[19] *id_bits[19] * temp_probe_zic.ext_int19_i;
    pending_bit[20] = temp_probe_zic.global_int_enable_bit[20] *id_bits[20] * temp_probe_zic.ext_int20_i;
    pending_bit[21] = temp_probe_zic.global_int_enable_bit[21] *id_bits[21] * temp_probe_zic.ext_int21_i;
    pending_bit[22] = temp_probe_zic.global_int_enable_bit[22] *id_bits[22] * temp_probe_zic.ext_int22_i;
    pending_bit[23] = temp_probe_zic.global_int_enable_bit[23] *id_bits[23] * temp_probe_zic.ext_int23_i;
    pending_bit[24] = temp_probe_zic.global_int_enable_bit[24] *id_bits[24] * temp_probe_zic.ext_int24_i;
    pending_bit[25] = temp_probe_zic.global_int_enable_bit[25] *id_bits[25] * temp_probe_zic.ext_int25_i;
    pending_bit[26] = temp_probe_zic.global_int_enable_bit[26] *id_bits[26] * temp_probe_zic.ext_int26_i;
    pending_bit[27] = temp_probe_zic.global_int_enable_bit[27] *id_bits[27] * temp_probe_zic.ext_int27_i;
    pending_bit[28] = temp_probe_zic.global_int_enable_bit[28] *id_bits[28] * temp_probe_zic.ext_int28_i;
    pending_bit[29] = temp_probe_zic.global_int_enable_bit[29] *id_bits[29] * temp_probe_zic.ext_int29_i;
    pending_bit[30] = temp_probe_zic.global_int_enable_bit[30] *id_bits[30] * temp_probe_zic.ext_int30_i;
    pending_bit[31] = temp_probe_zic.global_int_enable_bit[31] *id_bits[31] * temp_probe_zic.ext_int31_i;
    pending_bit[32] = temp_probe_zic.global_int_enable_bit[32] *id_bits[32] * temp_probe_zic.ext_int32_i;
    pending_bit[33] = temp_probe_zic.global_int_enable_bit[33] *id_bits[33] * temp_probe_zic.ext_int33_i;
    pending_bit[34] = temp_probe_zic.global_int_enable_bit[34] *id_bits[34] * temp_probe_zic.ext_int34_i;
    pending_bit[35] = temp_probe_zic.global_int_enable_bit[35] *id_bits[35] * temp_probe_zic.ext_int35_i;
    pending_bit[36] = temp_probe_zic.global_int_enable_bit[36] *id_bits[36] * temp_probe_zic.ext_int36_i;
    pending_bit[37] = temp_probe_zic.global_int_enable_bit[37] *id_bits[37] * temp_probe_zic.ext_int37_i;
    pending_bit[38] = temp_probe_zic.global_int_enable_bit[38] *id_bits[38] * temp_probe_zic.ext_int38_i;
    pending_bit[39] = temp_probe_zic.global_int_enable_bit[39] *id_bits[39] * temp_probe_zic.ext_int39_i;
    pending_bit[40] = temp_probe_zic.global_int_enable_bit[40] *id_bits[40] * temp_probe_zic.ext_int40_i;
    pending_bit[41] = temp_probe_zic.global_int_enable_bit[41] *id_bits[41] * temp_probe_zic.ext_int41_i;
    pending_bit[42] = temp_probe_zic.global_int_enable_bit[42] *id_bits[42] * temp_probe_zic.ext_int42_i;
    pending_bit[43] = temp_probe_zic.global_int_enable_bit[43] *id_bits[43] * temp_probe_zic.ext_int43_i;
    pending_bit[44] = temp_probe_zic.global_int_enable_bit[44] *id_bits[44] * temp_probe_zic.ext_int44_i;
    pending_bit[45] = temp_probe_zic.global_int_enable_bit[45] *id_bits[45] * temp_probe_zic.ext_int45_i;
    pending_bit[46] = temp_probe_zic.global_int_enable_bit[46] *id_bits[46] * temp_probe_zic.ext_int46_i;
   // pending_bit[47] = temp_probe_zic.global_int_enable_bit[47] *id_bits[47] * temp_probe_zic.ext_int47_i;
    pending_bit[47]  = 0;

    //Highest pending interrupt : level & priority
    //enable active interrupts : pending bit is high for few interrupts & their corresponding L_P info lies in zic_mem's int_ctl_addr
    //enable_mem : will have the active interrupts for comparison of level & priority : non-zero
    enable_mem[16'h1003] = zic_mem[16'h1003] * pending_bit[0];  
    enable_mem[16'h1007] = zic_mem[16'h1007] * pending_bit[1];  
    enable_mem[16'h100B] = zic_mem[16'h100B] * pending_bit[2];  
    enable_mem[16'h100F] = zic_mem[16'h100F] * pending_bit[3];  
    enable_mem[16'h1013] = zic_mem[16'h1013] * pending_bit[4];  
    enable_mem[16'h1017] = zic_mem[16'h1017] * pending_bit[5];  
    enable_mem[16'h101B] = zic_mem[16'h101B] * pending_bit[6];  
    enable_mem[16'h101F] = zic_mem[16'h101F] * pending_bit[7];  
    enable_mem[16'h1023] = zic_mem[16'h1023] * pending_bit[8];  
    enable_mem[16'h1027] = zic_mem[16'h1027] * pending_bit[9];  
    enable_mem[16'h102B] = zic_mem[16'h102B] * pending_bit[10]; 
    enable_mem[16'h102F] = zic_mem[16'h102F] * pending_bit[11]; 
    enable_mem[16'h1033] = zic_mem[16'h1033] * pending_bit[12]; 
    enable_mem[16'h1037] = zic_mem[16'h1037] * pending_bit[13]; 
    enable_mem[16'h103B] = zic_mem[16'h103B] * pending_bit[14]; 
    enable_mem[16'h103F] = zic_mem[16'h103F] * pending_bit[15]; 
    enable_mem[16'h1043] = zic_mem[16'h1043] * pending_bit[16]; 
    enable_mem[16'h1047] = zic_mem[16'h1047] * pending_bit[17]; 
    enable_mem[16'h104B] = zic_mem[16'h104B] * pending_bit[18]; 
    enable_mem[16'h104F] = zic_mem[16'h104F] * pending_bit[19]; 
    enable_mem[16'h1053] = zic_mem[16'h1053] * pending_bit[20]; 
    enable_mem[16'h1057] = zic_mem[16'h1057] * pending_bit[21]; 
    enable_mem[16'h105B] = zic_mem[16'h105B] * pending_bit[22]; 
    enable_mem[16'h105F] = zic_mem[16'h105F] * pending_bit[23]; 
    enable_mem[16'h1063] = zic_mem[16'h1063] * pending_bit[24]; 
    enable_mem[16'h1067] = zic_mem[16'h1067] * pending_bit[25]; 
    enable_mem[16'h106B] = zic_mem[16'h106B] * pending_bit[26]; 
    enable_mem[16'h106F] = zic_mem[16'h106F] * pending_bit[27]; 
    enable_mem[16'h1073] = zic_mem[16'h1073] * pending_bit[28]; 
    enable_mem[16'h1077] = zic_mem[16'h1077] * pending_bit[29]; 
    enable_mem[16'h107B] = zic_mem[16'h107B] * pending_bit[30]; 
    enable_mem[16'h107F] = zic_mem[16'h107F] * pending_bit[31]; 
    enable_mem[16'h1083] = zic_mem[16'h1083] * pending_bit[32]; 
    enable_mem[16'h1087] = zic_mem[16'h1087] * pending_bit[33]; 
    enable_mem[16'h108B] = zic_mem[16'h108B] * pending_bit[34]; 
    enable_mem[16'h108F] = zic_mem[16'h108F] * pending_bit[35]; 
    enable_mem[16'h1093] = zic_mem[16'h1093] * pending_bit[36]; 
    enable_mem[16'h1097] = zic_mem[16'h1097] * pending_bit[37]; 
    enable_mem[16'h109B] = zic_mem[16'h109B] * pending_bit[38]; 
    enable_mem[16'h109F] = zic_mem[16'h109F] * pending_bit[39]; 
    enable_mem[16'h10A3] = zic_mem[16'h10A3] * pending_bit[40]; 
    enable_mem[16'h10A7] = zic_mem[16'h10A7] * pending_bit[41]; 
    enable_mem[16'h10AB] = zic_mem[16'h10AB] * pending_bit[42]; 
    enable_mem[16'h10AF] = zic_mem[16'h10AF] * pending_bit[43]; 
    enable_mem[16'h10B3] = zic_mem[16'h10B3] * pending_bit[44]; 
    enable_mem[16'h10B7] = zic_mem[16'h10B7] * pending_bit[45]; 
    enable_mem[16'h10BB] = zic_mem[16'h10BB] * pending_bit[46]; 
    enable_mem[16'h10BF] = zic_mem[16'h10BF] * pending_bit[47]; 
   
   //Comparison Logic : Priority Resolver. 
    h_v = enable_mem[16'h1003];
    location = 16'h1003;
    foreach(enable_mem[key])
    begin
      if(enable_mem[key]>h_v)
      begin
        h_v = enable_mem[key];
        location = key;
      end
    end
  end

  if(temp_probe_zic.zic_ack_read_valid_en && (temp_probe_zic.ext_int0_i  ||  temp_probe_zic.ext_int1_i  ||	temp_probe_zic.ext_int2_i  ||   temp_probe_zic.ext_int3_i  ||  temp_probe_zic.ext_int4_i  ||   temp_probe_zic.ext_int5_i  ||				          
	   temp_probe_zic.ext_int6_i  ||  temp_probe_zic.ext_int7_i  ||	temp_probe_zic.ext_int8_i  || temp_probe_zic.ext_int9_i  ||  temp_probe_zic.ext_int10_i ||	temp_probe_zic.ext_int11_i  ||				            
	   temp_probe_zic.ext_int12_i  || temp_probe_zic.ext_int13_i  ||	 temp_probe_zic.ext_int14_i  ||temp_probe_zic.ext_int15_i  || temp_probe_zic.ext_int16_i  ||	 temp_probe_zic.ext_int17_i  ||				            
	   temp_probe_zic.ext_int18_i  ||	temp_probe_zic.ext_int19_i  ||	 temp_probe_zic.ext_int20_i  || temp_probe_zic.ext_int21_i  ||	temp_probe_zic.ext_int22_i  ||  temp_probe_zic.ext_int23_i  ||				            
	   temp_probe_zic.ext_int24_i  ||  temp_probe_zic.ext_int25_i  ||  temp_probe_zic.ext_int26_i  || temp_probe_zic.ext_int27_i  ||	 temp_probe_zic.ext_int28_i || temp_probe_zic.ext_int29_i  ||				            
	   temp_probe_zic.ext_int30_i  ||	temp_probe_zic.ext_int31_i  ||	 temp_probe_zic.ext_int32_i  ||temp_probe_zic.ext_int33_i  ||	 temp_probe_zic.ext_int34_i ||  temp_probe_zic.ext_int35_i  ||				            
	   temp_probe_zic.ext_int36_i  ||	 temp_probe_zic.ext_int37_i || temp_probe_zic.ext_int38_i  ||	  temp_probe_zic.ext_int39_i  ||	temp_probe_zic.ext_int40_i  ||	 temp_probe_zic.ext_int41_i  ||				           
	   temp_probe_zic.ext_int42_i  ||	temp_probe_zic.ext_int43_i  ||	 temp_probe_zic.ext_int44_i  ||temp_probe_zic.ext_int45_i  ||	temp_probe_zic.ext_int46_i )
)
  begin
  //the present ack_id computation
   case(location)
      16'h1003  :  begin  id =  16;    end  
      16'h1007  :  begin  id =  17;    end
      16'h100B  :  begin  id =  18;    end
      16'h100F  :  begin  id =  19;    end
      16'h1013  :  begin  id =  20;    end
      16'h1017  :  begin  id =  21;    end
      16'h101B  :  begin  id =  22;    end
      16'h101F  :  begin  id =  23;    end
      16'h1023  :  begin  id =  24;    end
      16'h1027  :  begin  id =  25;    end
      16'h102B  :  begin  id =  26;    end
      16'h102F  :  begin  id =  27;    end
      16'h1033  :  begin  id =  28;    end
      16'h1037  :  begin  id =  29;    end
      16'h103B  :  begin  id =  30;    end
      16'h103F  :  begin  id =  31;    end
      16'h1043  :  begin  id =  32;    end
      16'h1047  :  begin  id =  33;    end
      16'h104B  :  begin  id =  34;    end
      16'h104F  :  begin  id =  35;    end
      16'h1053  :  begin  id =  36;    end
      16'h1057  :  begin  id =  37;    end
      16'h105B  :  begin  id =  38;    end
      16'h105F  :  begin  id =  39;    end
      16'h1063  :  begin  id =  40;    end
      16'h1067  :  begin  id =  41;    end
      16'h106B  :  begin  id =  42;    end
      16'h106F  :  begin  id =  43;    end
      16'h1073  :  begin  id =  44;    end
      16'h1077  :  begin  id =  45;    end
      16'h107B  :  begin  id =  46;    end
      16'h107F  :  begin  id =  47;    end
      16'h1083  :  begin  id =  48;    end
      16'h1087  :  begin  id =  49;    end
      16'h108B  :  begin  id =  50;    end
      16'h108F  :  begin  id =  51;    end
      16'h1093  :  begin  id =  52;    end
      16'h1097  :  begin  id =  53;    end
      16'h109B  :  begin  id =  54;    end
      16'h109F  :  begin  id =  55;    end
      16'h10A3  :  begin  id =  56;    end
      16'h10A7  :  begin  id =  57;    end
      16'h10AB  :  begin  id =  58;    end
      16'h10AF  :  begin  id =  59;    end
      16'h10B3  :  begin  id =  60;    end
      16'h10B7  :  begin  id =  61;    end
      16'h10BB  :  begin  id =  62;    end
      16'h10BF  :  begin  id =  63;    end

     // default   :  `uvm_error("Interrupt ID",$sformatf("Interrupt ID not found"))

    endcase

    // Updation of Interrupt specific : ID , L_P & IVT_PC 
    temp_active_lvl_priority = zic_mem[location]; 
    temp_int_id = id;

    
         
    //interrupt vector table PC computation : mtvec_base_addr + 4*interrupt_id
    ivt_pc = mtvec_base + 4*temp_int_id;
    $display("ivtpc : 0x%0h" , ivt_pc);
   
     //Updte mepc (pc interrupted) ,  mcause(prev IL-23:16 , I/E:63 , current ID :11:0, 30 : 1 minhv , 29:28 : mpp : 11 ,mpie : 27) ,
     //mintstatus(current interrupt level & priority)

     // mcause     :  64'h8000_0000_78FF_0FFF  - 342
     // mepc       :  64'h0000_0000_000F_FFFF  - 341
     // mintstatus :  64'h0000_0000_0000_00FF  - FC0


      //mcause update
      csr_memory[12'h342  ][23:16] = 0;
      csr_memory[12'h342  ][11:0]  = temp_int_id;
      csr_memory[12'h342  ][30:28] = 3'b111;
      csr_memory[12'h342  ][27]    = 0;
       
      //mintstatus update
      csr_memory[12'hFC0  ] = 64'h0000_0000_0000_00FF & temp_active_lvl_priority ; 

  end

   // Clear Global_int_enable after acknowledging interrupt
   if(temp_interrupt ==1 &&  temp_probe_zic.global_int_enable_bit==0 )
   begin
     interrupt_active = 1;
     $display("interrupt active");
     interrupted_pc = program_counter; // the PC which got interrupt
     $display("interrupted pc : 0x%0h", interrupted_pc);
     //mepc update
     csr_memory[12'h341  ] = 64'h0000_0000_000F_FFFF & interrupted_pc ;
     //mcause interrupt bit 
     csr_memory[12'h342  ][63]    = temp_interrupt ;



    //clear pending bit :  when the interrupt is acknowledged.
    case(id)
      16  :  id_bits[0]   = 0; 
      17  :  id_bits[1]   = 0; 
      18  :  id_bits[2]   = 0; 
      19  :  id_bits[3]   = 0; 
      20  :  id_bits[4]   = 0; 
      21  :  id_bits[5]   = 0; 
      22  :  id_bits[6]   = 0; 
      23  :  id_bits[7]   = 0; 
      24  :  id_bits[8]   = 0; 
      25  :  id_bits[9]   = 0; 
      26  :  id_bits[10]  = 0; 
      27  :  id_bits[11]  = 0; 
      28  :  id_bits[12]  = 0; 
      29  :  id_bits[13]  = 0; 
      30  :  id_bits[14]  = 0; 
      31  :  id_bits[15]  = 0; 
      32  :  id_bits[16]  = 0; 
      33  :  id_bits[17]  = 0; 
      34  :  id_bits[18]  = 0; 
      35  :  id_bits[19]  = 0; 
      36  :  id_bits[20]  = 0; 
      37  :  id_bits[21]  = 0; 
      38  :  id_bits[22]  = 0; 
      39  :  id_bits[23]  = 0; 
      40  :  id_bits[24]  = 0; 
      41  :  id_bits[25]  = 0; 
      42  :  id_bits[26]  = 0; 
      43  :  id_bits[27]  = 0; 
      44  :  id_bits[28]  = 0; 
      45  :  id_bits[29]  = 0; 
      46  :  id_bits[30]  = 0; 
      47  :  id_bits[31]  = 0; 
      48  :  id_bits[32]  = 0; 
      49  :  id_bits[33]  = 0; 
      50  :  id_bits[34]  = 0; 
      51  :  id_bits[35]  = 0; 
      52  :  id_bits[36]  = 0; 
      53  :  id_bits[37]  = 0; 
      54  :  id_bits[38]  = 0; 
      55  :  id_bits[39]  = 0; 
      56  :  id_bits[40]  = 0; 
      57  :  id_bits[41]  = 0; 
      58  :  id_bits[42]  = 0; 
      59  :  id_bits[43]  = 0; 
      60  :  id_bits[44]  = 0; 
      61  :  id_bits[45]  = 0; 
      62  :  id_bits[46]  = 0; 
      63  :  id_bits[47]  = 0; 
    endcase //Clear_pending bits

  end  

  if (temp_probe_zic.zic_eoi_valid)
  begin
    temp_eoi_id = temp_probe_zic.zic_mmr_eoi_id;
    if(temp_eoi_id == temp_int_id)
    begin
      $display (" This particular ID is fully serviced %d" , id);
      id =0 ;
      //mcause update - remains same till next interrupt 
      //mepc update - TBD
    end
  end       

  $display("global int enable : 0x%0h" , temp_probe_zic.global_int_enable_bit);
  end
endfunction : zic_operation


 
function void riscv_ref_alu :: config_reg(riscv_txn temp_probe_zic);
        
    logic zic_flag=0;
    int count;
              
    foreach(zic_ctl_address[i])
    begin
      if(temp_probe_zic.zic_mmr_write_addr==zic_ctl_address[i])
      begin
        zic_flag=1'b1;
        count=i;
      end
      if(zic_flag && temp_probe_zic.zic_mmr_write_en)
      begin
        `uvm_info(" Level and Priority",$sformatf("Configuring level and priority  "), UVM_MEDIUM)

        zic_mem[temp_probe_zic.zic_mmr_write_addr]=temp_probe_zic.zic_mmr_write_data;
        `uvm_info("Level and Priority",$sformatf("Value : %0d, Address : %0h \n",temp_probe_zic.zic_mmr_write_data,temp_probe_zic.zic_mmr_write_addr), UVM_MEDIUM)
      end
      if(zic_flag && temp_probe_zic.zic_mmr_read_en)
      begin
        if(zic_mem[temp_probe_zic.zic_mmr_read_addr]===temp_probe_zic.zic_mmr_read_data)
        begin
          `uvm_info(" Level and Priority",$sformatf("VALUE MATCH Value : %0d, Address : %0h\n ",temp_probe_zic.zic_mmr_read_data,temp_probe_zic.zic_mmr_read_addr), UVM_MEDIUM)
        end
        else
        begin
          `uvm_error("zic_int_en_reg",$sformatf("VALUE MISSMATCH RTL Value : %0d, Address : %0h ",temp_probe_zic.zic_mmr_read_data,temp_probe_zic.zic_mmr_read_addr))
          `uvm_error("zic_int_en_reg",$sformatf("VALUE MISSMATCH REF Value : %0d, Address : %0h \n",zic_mem[temp_probe_zic.zic_mmr_read_addr],temp_probe_zic.zic_mmr_read_addr))
        
        end
      end
      zic_flag=0;
    end
  endfunction :config_reg 

