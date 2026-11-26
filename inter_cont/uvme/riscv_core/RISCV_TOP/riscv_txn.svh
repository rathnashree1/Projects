class riscv_txn extends uvm_sequence_item;

  `uvm_object_utils(riscv_txn)

       logic  [6:0]  opcode;
  rand logic  [4:0]  rs1;
  rand logic  [4:0]  rs2;
  rand logic  [4:0]  rd;
       logic  [2:0]  func3;
       logic  [6:0]  func7;
  rand logic [31:0]  immediate;
  
       logic [31:0]  IN_instruction;
       logic [31:0]  OUT_instruction;
  rand INSTRUCTION_TYPE instruction;
  rand OPERATION operation;
       CSR_REG   csr_register;
       logic [19:0]  program_counter;
       logic [63:0]  alu_out;
       logic  stall_pipeline;
       logic  stall_en;
       logic          carry;
       logic          zero;
       logic          reg_wr_en;
       logic  [63:0]  reg_wr_data;
       logic   [4:0]  reg_wr_addr;
       logic          mem_wr_en;
       logic          mem_rd_en;
       logic   [7:0]  mem_byte_en;
       logic  [63:0]  mem_wr_addr;
       logic  [63:0]  mem_wr_data;

       // CSR register
       logic  [63:0] temp_csr_read_data;
       logic  [63:0] final_csr_read_data;
       logic  [63:0] temp_csr_rs1_data;
       logic  [63:0] temp_csr_rs1_masked_data; //Masked RS1 data
    rand   logic [11:0]  csr_addr;
       logic  [63:0] csr_read_data;
       logic  [63:0] csr_write_data;
       logic  csr_write_en; //control signals.
       logic  csr_set_en;
       logic  csr_clear_en;
       logic  csr_read_en; 

       logic       interrupt_valid;
       logic       mie_set; 
       logic       mie_clear; 
       logic       mstatus_mie; 
       logic [7:0] zic_mmr_ack_id;
       logic [7:0] zic_mmr_eoi_id;

       logic       exception_valid;
       logic [63:0]exception_code; 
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
       logic      mret_valid;
       
       logic [31:0] zic_mmr_read_data;			    		
       logic [7:0] 	highest_pending_lvl_pr;


  logic  	    zic_mmr_write_en;     
  logic [15:0] zic_mmr_write_addr;   
  logic [31:0] zic_mmr_write_data;  
  logic  	    zic_mmr_read_en;	  
  logic [15:0] zic_mmr_read_addr;	  
  logic  	    zic_ack_read_valid_en;  
  logic  	    zic_eoi_valid;		  			  		  
  logic [47:0] global_int_enable_bit;		
  logic   	    global_int_enable_valid;	 
  logic  	    ext_int0_i;	  
  logic  	    ext_int1_i;	  
  logic  	    ext_int2_i;	  
  logic  	    ext_int3_i;	  
  logic  	    ext_int4_i;	  
  logic  	    ext_int5_i;	  
  logic  	    ext_int6_i;	  
  logic  	    ext_int7_i;	  
  logic  	    ext_int8_i;	  
  logic  	    ext_int9_i;	  
  logic  	    ext_int10_i;	  
  logic  	    ext_int11_i;	  
  logic  	    ext_int12_i;	  
  logic  	    ext_int13_i;	  
  logic  	    ext_int14_i;	  
  logic  	    ext_int15_i;	  
  logic  	    ext_int16_i;	  
  logic  	    ext_int17_i;	  
  logic  	    ext_int18_i;	  
  logic  	    ext_int19_i;	  
  logic  	    ext_int20_i;	  
  logic  	    ext_int21_i;	  
  logic  	    ext_int22_i;	  
  logic  	    ext_int23_i;	  
  logic  	    ext_int24_i;	  
  logic  	    ext_int25_i;	  
  logic  	    ext_int26_i;	  
  logic  	    ext_int27_i;	  
  logic  	    ext_int28_i;	  
  logic  	    ext_int29_i;	  
  logic  	    ext_int30_i;	  
  logic  	    ext_int31_i;	  
  logic  	    ext_int32_i;	  
  logic  	    ext_int33_i;	  
  logic  	    ext_int34_i;	  
  logic  	    ext_int35_i;	  
  logic  	    ext_int36_i;	  
  logic  	    ext_int37_i;	  
  logic  	    ext_int38_i;	  
  logic  	    ext_int39_i;	  
  logic  	    ext_int40_i;	  
  logic  	    ext_int41_i;	  
  logic  	    ext_int42_i;	  
  logic  	    ext_int43_i;	  
  logic  	    ext_int44_i;	  
  logic  	    ext_int45_i;	  
  logic  	    ext_int46_i;	  

       
  constraint INSTRUCTION_OPERATION_REL
  {
    
  `ifdef ZILLA_64_BIT 
    (instruction == R_TYPE)  -> operation inside {ADD,SUB,SLL,SRL,SRA,AND,OR,XOR,SLT,SLTU,ADDW,SUBW,SLLW,SRLW,SRAW,          
                                                  MUL,MULH,MULHU,MULHSU,DIV,DIVU,REM,REMU,MULW,DIVW,DIVUW,REMW,REMUW     // M-extension instruction
						  ,CGT,CGTE,CGTU,CGTEU,CLT,CLTE,CLTU,CLTEU,CEQ,CNE,ROR,ROL};                   // Custom instruction
    
  `elsif ZILLA_32_BIT 
    (instruction == R_TYPE)  -> operation inside {ADD,SUB,SLL,SRL,SRA,AND,OR,XOR,SLT,SLTU,          
                                                  MUL,MULH,MULHU,MULHSU,DIV,DIVU,REM,REMU,          // M-extension instruction
						  CGT,CGTE,CGTU,CGTEU,CLT,CLTE,CLTU,CLTEU,CEQ,CNE,ROR,ROL};   //32bit
    
  `endif
    
  `ifdef ZILLA_64_BIT 
    (instruction == I_TYPE)  -> operation inside {ADDI,SLLI,SRLI,SRAI,ANDI,ORI,XORI,SLTI,SLTIU,ADDIW,SRLIW,SLLIW,SRAIW,
	                                              LB,LH,LW,LD,LBU,LHU,LWU,JALR/*,MRET,ECALL,EBREAK*/                                              // Load instruction
						                         ,ROLI,RORI };                         // Custom instruction
    (instruction == S_TYPE)  -> operation inside {SB,SH,SW,SD};                                                               // Store instruction
 
 `elsif ZILLA_32_BIT 
    (instruction == I_TYPE)  -> operation inside {ADDI,SLLI,SRLI,SRAI,ANDI,ORI,XORI,SLTI,SLTIU,
	                                              LB,LH,LW,LBU,LHU,JALR/*,MRET,ECALL,EBREAK*/                                              // Load instruction
						                          ,ROLI,RORI };   
    (instruction == S_TYPE)  -> operation inside {SB,SH,SW};                                                               // Store instruction
  `endif


    (instruction == SB_TYPE) -> operation inside {BEQ,BNE,BGE,BGEU,BLT,BLTU};                                                 // Conditional Jump

	  (instruction == U_TYPE)  -> operation inside {LUI,AUIPC,MVIR,MVIRU};

    (instruction == UJ_TYPE) -> operation inside {JAL};                                                                       // Unconditional Jump

    (instruction == INVALID_TYPE) -> operation inside {INVALID_OPER};

    (instruction == CSR_TYPE) -> operation inside{CSRRW, CSRRS, CSRRC};

    (instruction == CSRI_TYPE) -> operation inside {CSRRWI, CSRRSI, CSRRCI };
  }

  constraint SHIFT_OPER_IMMEDIATE_CONSTRAINT
  {
    // For SRAI immediate[11:5] should be 7'b0100000
    (operation==SRAI)||(operation==SRAIW) -> (immediate[11:5]==7'b0100000);

    // For SRLI || SLLI  immediate[11:5] should be 7'b0000000
    (operation==SRLI || operation==SLLI || operation== SLLIW || operation == SRLIW) -> (immediate[11:5] == 7'b0000000);
  }

 constraint CSR_OPER_RW_CONSTRAINT
  {
    // For SRAI immediate[11:5] should be 7'b0100000
    (operation==CSRRW)||(operation == CSRRWI) -> ( csr_addr inside {

        12'hB00,  12'hB02 ,
        12'hB03,12'hB04,12'hB05,12'hB06,12'hB07,12'hB08,12'hB09,12'hB0A,12'hB0B,12'hB0C,12'hB0D,12'hB0E,12'hB0F,
	    12'hB10,12'hB11,12'hB12,12'hB13,12'hB14,12'hB15,12'hB16,12'hB17,12'hB18,12'hB19,12'hB1A,12'hB1B,12'hB1C,
        12'hB1D, 12'hB1E,12'hB1F,

        12'hBC0, 
        //12'hFC0,
     
        12'h323,12'h324,12'h325,12'h326,12'h327,12'h328,12'h329,12'h32A,12'h32B,12'h32C,12'h32D,12'h32E,12'h32F,                  
        12'h330,12'h331,12'h332,12'h333,12'h334,12'h335,12'h336,12'h337,12'h338,12'h339,12'h33A,12'h33B,12'h33C,
        12'h33D,12'h33E,12'h33F, 12'h304,    

        12'h300,  12'h305 ,  12'h344,    12'h342,  12'h343,  12'h341,  12'h340
        });                     
  }
 
 constraint CSR_OPER_RWRC_CONSTRAINT
  {
    // RSRC - read set and read clear related constraint 
    // For SRAI immediate[11:5] should be 7'b0100000
    (operation==CSRRS)|| (operation ==CSRRC)||(operation == CSRRSI)||(operation == CSRRCI) -> ( csr_addr inside {
          12'h300,  12'h304,  12'h305 ,  12'h344,   12'h342,  12'h340, 12'h320  
     });

  }

   constraint CSR_OPER_READ_ONLY_CONSTRAINT
  {
    //  For Read only CSR registers , zimm or rs1 should be 0 and r0 respectively
   (
   ((csr_addr==  12'h301) ||(csr_addr ==  12'hF11)|| (csr_addr==  12'hF12) || 
   (csr_addr==  12'hF13 ) || (csr_addr==  12'hF14 ))
   && (operation == CSRRSI || operation == CSRRCI || operation == CSRRS || operation ==CSRRC) 
   ) -> rs1 == 5'b0 ;           
  }

  constraint DATA_MEM_ALIGNED_ADDR
  {
    (operation==LH || operation==LHU || operation==SH)  -> immediate[0]   == 1'b0;
    (operation==LW || operation==LWU || operation==SW)  -> immediate[1:0] == 2'b00;
    (operation==LD || operation==SD)                    -> immediate[2:0] == 3'b000;
  }

  constraint INSTR_MEM_WORD_ALIGNED_ADDR
  {
    (operation == JAL)   -> (immediate[1] == 1'b0 );   
    (operation == JALR)  -> (immediate[1:0] == 2'b00 );   
    (operation == BEQ || operation == BNE || operation == BGE || operation == BGEU || operation == BLT || operation == BLTU )  -> (immediate[1] ==   1'b0 );
  }

  constraint CONDITIONAL_POSITIVE_JUMP
  {
    (operation == BEQ || operation == BNE || operation == BGE || operation == BGEU || operation == BLT || operation == BLTU ) -> (immediate[12] == 1'b0 );
    (operation == BEQ || operation == BNE || operation == BGE || operation == BGEU || operation == BLT || operation == BLTU ) -> (immediate[11:2] != 0 );
  }

  constraint UNCONDITIONAL_POSITIVE_JUMP
  {
    (operation == JAL) -> (immediate[20] == 1'b0 );
    (instruction==UJ_TYPE) -> (immediate[20:1] != 0 );
  }

  
  extern function new (string name = "riscv_txn");
  extern function void instruction_pack(INSTRUCTION_TYPE instruction,OPERATION operation, CSR_REG csr_register,ref logic [31:0] msg_array);
  extern function void instruction_unpack(ref logic [31:0]msg_array);
  extern function string get_transaction_print();
	
endclass : riscv_txn	

function riscv_txn::new(string name = "riscv_txn");
  super.new(name);
endfunction : new 

function void riscv_txn::instruction_pack(INSTRUCTION_TYPE instruction,OPERATION operation,CSR_REG csr_register,ref logic [31:0] msg_array);
  begin
    //---R_TYPE---//
    if(instruction==R_TYPE)
    begin
      case(operation)
        ADD    : begin  func3 = 3'b000;  func7 = 7'b0000000;  opcode = 7'b0110011;  end
        SUB    : begin  func3 = 3'b000;  func7 = 7'b0100000;  opcode = 7'b0110011;  end
        SLL    : begin  func3 = 3'b001;  func7 = 7'b0000000;  opcode = 7'b0110011;  end
        SLT    : begin  func3 = 3'b010;  func7 = 7'b0000000;  opcode = 7'b0110011;  end
        SLTU   : begin  func3 = 3'b011;  func7 = 7'b0000000;  opcode = 7'b0110011;  end
        XOR    : begin  func3 = 3'b100;  func7 = 7'b0000000;  opcode = 7'b0110011;  end
        SRL    : begin  func3 = 3'b101;  func7 = 7'b0000000;  opcode = 7'b0110011;  end
        SRA    : begin  func3 = 3'b101;  func7 = 7'b0100000;  opcode = 7'b0110011;  end
        OR     : begin  func3 = 3'b110;  func7 = 7'b0000000;  opcode = 7'b0110011;  end
        AND    : begin  func3 = 3'b111;  func7 = 7'b0000000;  opcode = 7'b0110011;  end
       
       	MUL    : begin  func3 = 3'b000;  func7 = 7'b0000001;  opcode = 7'b0110011;  end 
        MULH   : begin  func3 = 3'b001;  func7 = 7'b0000001;  opcode = 7'b0110011;  end
        MULHSU : begin  func3 = 3'b010;  func7 = 7'b0000001;  opcode = 7'b0110011;  end
        MULHU  : begin  func3 = 3'b011;  func7 = 7'b0000001;  opcode = 7'b0110011;  end
        DIV    : begin  func3 = 3'b100;  func7 = 7'b0000001;  opcode = 7'b0110011;  end
        DIVU   : begin  func3 = 3'b101;  func7 = 7'b0000001;  opcode = 7'b0110011;  end
        REM    : begin  func3 = 3'b110;  func7 = 7'b0000001;  opcode = 7'b0110011;  end
        REMU   : begin  func3 = 3'b111;  func7 = 7'b0000001;  opcode = 7'b0110011;  end
        
        ADDW   : begin  func3 = 3'b000;  func7 = 7'b0000000;  opcode = 7'b0111011;  end
        SUBW   : begin  func3 = 3'b000;  func7 = 7'b0100000;  opcode = 7'b0111011;  end
        SLLW   : begin  func3 = 3'b001;  func7 = 7'b0000000;  opcode = 7'b0111011;  end
        SRLW   : begin  func3 = 3'b101;  func7 = 7'b0000000;  opcode = 7'b0111011;  end
        SRAW   : begin  func3 = 3'b101;  func7 = 7'b0100000;  opcode = 7'b0111011;  end

       	MULW   : begin  func3 = 3'b000;  func7 = 7'b0000001;  opcode = 7'b0111011;  end
       	DIVW   : begin  func3 = 3'b100;  func7 = 7'b0000001;  opcode = 7'b0111011;  end 
        DIVUW  : begin  func3 = 3'b101;  func7 = 7'b0000001;  opcode = 7'b0111011;  end 
        REMW   : begin  func3 = 3'b110;  func7 = 7'b0000001;  opcode = 7'b0111011;  end 
        REMUW  : begin  func3 = 3'b111;  func7 = 7'b0000001;  opcode = 7'b0111011;  end 

        CGT    : begin  func3 = 3'b000;  func7 = 7'b0000000;  opcode = 7'b1111011;  end
        CGTE   : begin  func3 = 3'b000;  func7 = 7'b0100000;  opcode = 7'b1111011;  end
        CGTU   : begin  func3 = 3'b001;  func7 = 7'b0000000;  opcode = 7'b1111011;  end
        CGTEU  : begin  func3 = 3'b001;  func7 = 7'b0100000;  opcode = 7'b1111011;  end 
        CLT    : begin  func3 = 3'b010;  func7 = 7'b0000000;  opcode = 7'b1111011;  end
        CLTE   : begin  func3 = 3'b010;  func7 = 7'b0100000;  opcode = 7'b1111011;  end 
        CLTU   : begin  func3 = 3'b011;  func7 = 7'b0000000;  opcode = 7'b1111011;  end 
        CLTEU  : begin  func3 = 3'b011;  func7 = 7'b0100000;  opcode = 7'b1111011;  end 
        CEQ    : begin  func3 = 3'b100;  func7 = 7'b0000000;  opcode = 7'b1111011;  end 
        CNE    : begin  func3 = 3'b101;  func7 = 7'b0000000;  opcode = 7'b1111011;  end

        ROL    : begin  func3 = 3'b110;  func7 = 7'b0000000;  opcode = 7'b1111011;  end
        ROR    : begin  func3 = 3'b111;  func7 = 7'b0000000;  opcode = 7'b1111011;  end    



        default: begin  func3 = 3'b000;  func7 = 7'b0000000;  opcode = 7'b0000000;  end
      
      endcase

      //---R_TYPE Instruction packing
      msg_array={func7,rs2,rs1,func3,rd,opcode};
    end	

    //---I_TYPE---//
    else if(instruction==I_TYPE)
    begin
      case(operation)
        ADDI   : begin  func3 = 3'b000;  opcode = 7'b0010011;  end
        SLLI   : begin  func3 = 3'b001;  opcode = 7'b0010011;  end
        SLTI   : begin  func3 = 3'b010;  opcode = 7'b0010011;  end
        SLTIU  : begin  func3 = 3'b011;  opcode = 7'b0010011;  end
        XORI   : begin  func3 = 3'b100;  opcode = 7'b0010011;  end
        SRLI   : begin  func3 = 3'b101;  opcode = 7'b0010011;  end
        SRAI   : begin  func3 = 3'b101;  opcode = 7'b0010011;  end
        ORI    : begin  func3 = 3'b110;  opcode = 7'b0010011;  end
        ANDI   : begin  func3 = 3'b111;  opcode = 7'b0010011;  end
        
        LB     : begin  func3 = 3'b000;  opcode = 7'b0000011;  end
        LH     : begin  func3 = 3'b001;  opcode = 7'b0000011;  end
        LW     : begin  func3 = 3'b010;  opcode = 7'b0000011;  end
        LD     : begin  func3 = 3'b011;  opcode = 7'b0000011;  end
        LBU    : begin  func3 = 3'b100;  opcode = 7'b0000011;  end
        LHU    : begin  func3 = 3'b101;  opcode = 7'b0000011;  end
        LWU    : begin  func3 = 3'b110;  opcode = 7'b0000011;  end
        
        ADDIW  : begin  func3 = 3'b000;  opcode = 7'b0011011;  end
        SLLIW  : begin  func3 = 3'b001;  opcode = 7'b0011011;  end
        SRLIW  : begin  func3 = 3'b101;  opcode = 7'b0011011;  end
        SRAIW  : begin  func3 = 3'b101;  opcode = 7'b0011011;  end
        
        JALR   : begin  func3 = 3'b000;  opcode = 7'b1100111;  end
        
        MRET   : begin func3 = 3'b000;  opcode = 7'b1110011;  immediate = 12'b0011000_00010; rs1 = 5'b00000; rd = 5'b00000; end
        ECALL   : begin func3 = 3'b000;  opcode = 7'b1110011;  immediate = 12'b0000000_00000; rs1 = 5'b00000; rd = 5'b00000; end
        EBREAK   : begin func3 = 3'b000;  opcode = 7'b1110011;  immediate = 12'b0000001_00000; rs1 = 5'b00000; rd = 5'b00000; end


        ROLI   : begin  func3 = 3'b110;  opcode = 7'b1110111;  end
        RORI   : begin  func3 = 3'b111;  opcode = 7'b1110111;  end

               default: begin  func3 = 3'b000;  opcode = 7'b0000000;  end
      
      endcase
      //---I_TYPE Instruction packing
      msg_array={immediate[11:0],rs1,func3,rd,opcode};
    end
   

    else if(instruction==CSR_TYPE)
    begin
      case(operation)
        CSRRW   : begin  func3 = 3'b001;  opcode = 7'b1110011;  end
        CSRRS   : begin  func3 = 3'b010;  opcode = 7'b1110011;  end
        CSRRC   : begin  func3 = 3'b011;  opcode = 7'b1110011;  end
     
      default: begin  func3 = 3'b000;  opcode = 7'b0000000;  end
      
     endcase
      //---I_TYPE Instruction packing
      msg_array={csr_addr,rs1,func3,rd,opcode};
    end
    
    else if(instruction==CSRI_TYPE)
    begin        
      case(operation)
        CSRRWI   : begin  func3 = 3'b101;  opcode = 7'b1110011;  end
        CSRRSI   : begin  func3 = 3'b110;  opcode = 7'b1110011;  end
        CSRRCI   : begin  func3 = 3'b111;  opcode = 7'b1110011;  end
       
      default: begin  func3 = 3'b000;  opcode = 7'b0000000;  end
      
      endcase
      //---I_TYPE Instruction packing
      msg_array={csr_addr,rs1,func3,rd,opcode}; //rs1 = zimm - TBD
    end



    //---S_TYPE---//
    else if(instruction==S_TYPE)
    begin
      case(operation)
        SB   : begin  func3 = 3'b000;  opcode = 7'b0100011;  end
        SH   : begin  func3 = 3'b001;  opcode = 7'b0100011;  end
        SW   : begin  func3 = 3'b010;  opcode = 7'b0100011;  end
        SD   : begin  func3 = 3'b011;  opcode = 7'b0100011;  end
        
        default: begin  func3 = 3'b000;  opcode = 7'b0000000;  end
      endcase
      //---S_TYPE Instruction packing
      msg_array={immediate[11:5],rs2,rs1,func3,immediate[4:0],opcode};
    end
    
    //---SB_TYPE---//
    else if(instruction==SB_TYPE)
    begin
      case(operation)
        BEQ   : begin  func3 = 3'b000;  opcode = 7'b1100011;  end
        BNE   : begin  func3 = 3'b001;  opcode = 7'b1100011;  end
        BLT   : begin  func3 = 3'b100;  opcode = 7'b1100011;  end
        BGE   : begin  func3 = 3'b101;  opcode = 7'b1100011;  end
        BLTU  : begin  func3 = 3'b110;  opcode = 7'b1100011;  end
        BGEU  : begin  func3 = 3'b111;  opcode = 7'b1100011;  end
        
        default: begin  func3 = 3'b000;  opcode = 7'b0000000;  end
      endcase
      //---SB_TYPE Instruction packing
      msg_array={immediate[12],immediate[10:5],rs2,rs1,func3,immediate[4:1],immediate[11],opcode};  
    end
    
    //---U_TYPE---//
    else if(instruction==U_TYPE)
    begin
      case(operation)
        LUI   : begin  opcode = 7'b0110111;  end
        AUIPC : begin  opcode = 7'b0010111;  end

        MVIR  : begin  opcode = 7'b1011011;  end
        MVIRU : begin  opcode = 7'b0101011;  end

        default: opcode = 7'b0000000;
      endcase
      //---U_TYPE Instruction packing
      msg_array={immediate[31:12],rd,opcode};
    end
    
    //---UJ_TYPE---//
    else if(instruction==UJ_TYPE)
    begin
      case(operation)
        JAL : begin  opcode = 7'b1101111;  end
        default: opcode = 7'b0000000;
      endcase
      //---UJ_TYPE Instruction packing
      msg_array={immediate[20],immediate[10:1],immediate[11],immediate[19:12],rd,opcode};
    end

    else
      `uvm_error("RISCV_TXN : INVALID INSTRUCTION",$sformatf(" INVALID INSTRUCTION_TYPE GENERATED "))
  end
endfunction : instruction_pack

//--- INSTRUCTION UNPACKING
function void riscv_txn::instruction_unpack(ref logic [31:0]msg_array);
  IN_instruction = msg_array;
  opcode = msg_array[6:0];
  begin
    case(opcode)
                   //---R_TYPE Instruction Unpacking
      7'b0110011 : begin
                     csr_register = INVALID_REG;
                     instruction = R_TYPE;			
                     rd    = msg_array [11:7];
                     rs1   = msg_array [19:15];
                     rs2   = msg_array [24:20];
                     func3 = msg_array [14:12];
                     func7 = msg_array [31:25];
                     if(func3==3'b000 && func7==7'b0000000) operation = ADD;
                     if(func3==3'b000 && func7==7'b0100000) operation = SUB;
		     if(func3==3'b001 && func7==7'b0000000) operation = SLL;
                     if(func3==3'b010 && func7==7'b0000000) operation = SLT;
                     if(func3==3'b011 && func7==7'b0000000) operation = SLTU;
                     if(func3==3'b100 && func7==7'b0000000) operation = XOR;
                     if(func3==3'b101 && func7==7'b0000000) operation = SRL;
                     if(func3==3'b101 && func7==7'b0100000) operation = SRA;
                     if(func3==3'b110 && func7==7'b0000000) operation = OR;
                     if(func3==3'b111 && func7==7'b0000000) operation = AND;                     
		     if(func3==3'b000 && func7==7'b0000001) operation = MUL;
                     if(func3==3'b001 && func7==7'b0000001) operation = MULH;
                     if(func3==3'b010 && func7==7'b0000001) operation = MULHSU;
                     if(func3==3'b011 && func7==7'b0000001) operation = MULHU;
                     if(func3==3'b100 && func7==7'b0000001) operation = DIV;
                     if(func3==3'b101 && func7==7'b0000001) operation = DIVU;
                     if(func3==3'b110 && func7==7'b0000001) operation = REM;
                     if(func3==3'b111 && func7==7'b0000001) operation = REMU;
                   end
      7'b0111011 : begin

                     csr_register = INVALID_REG;
                     instruction = R_TYPE;			
                     rd    = msg_array [11:7];
                     rs1   = msg_array [19:15];
                     rs2   = msg_array [24:20];
                     func3 = msg_array [14:12];
                     func7 = msg_array [31:25];
                     if(func3==3'b000 && func7==7'b0000000) operation = ADDW;
                     if(func3==3'b000 && func7==7'b0100000) operation = SUBW;
                     if(func3==3'b001 && func7==7'b0000000) operation = SLLW;
                     if(func3==3'b101 && func7==7'b0000000) operation = SRLW;
                     if(func3==3'b101 && func7==7'b0100000) operation = SRAW;
                     if(func3==3'b000 && func7==7'b0000001) operation = MULW;
                     if(func3==3'b100 && func7==7'b0000001) operation = DIVW;
                     if(func3==3'b101 && func7==7'b0000001) operation = DIVUW;
                     if(func3==3'b110 && func7==7'b0000001) operation = REMW;
                     if(func3==3'b111 && func7==7'b0000001) operation = REMUW;
 
                   end

      7'b1111011 : begin                   // 09/06/21
                     instruction = R_TYPE;			
                     csr_register = INVALID_REG;
                     rd    = msg_array [11:7];
                     rs1   = msg_array [19:15];
                     rs2   = msg_array [24:20];
                     func3 = msg_array [14:12];
                     func7 = msg_array [31:25];
                     if(func3==3'b000 && func7==7'b0000000) operation = CGT;  
                     if(func3==3'b000 && func7==7'b0100000) operation = CGTE;
                     if(func3==3'b001 && func7==7'b0000000) operation = CGTU;
                     if(func3==3'b001 && func7==7'b0100000) operation = CGTEU;
                     if(func3==3'b010 && func7==7'b0000000) operation = CLT;
                     if(func3==3'b010 && func7==7'b0100000) operation = CLTE; 
                     if(func3==3'b011 && func7==7'b0000000) operation = CLTU;
                     if(func3==3'b011 && func7==7'b0100000) operation = CLTEU;
                     if(func3==3'b100 && func7==7'b0000000) operation = CEQ;
                     if(func3==3'b101 && func7==7'b0000000) operation = CNE;
                     if(func3==3'b110 && func7==7'b0000000) operation = ROL;
                     if(func3==3'b111 && func7==7'b0000000) operation = ROR;
 
                   end

                 
                   //---I_TYPE Instruction Unpacking
      7'b0000011 : begin
                     instruction = I_TYPE;
                     csr_register = INVALID_REG;
                     rd    = msg_array [11:7];
                     rs1   = msg_array [19:15];
                     func3 = msg_array [14:12];
                     immediate = {{20{msg_array[31]}},msg_array[31:20]};
                     if(func3==3'b000)  operation = LB;
                     if(func3==3'b001)  operation = LH;
                     if(func3==3'b010)  operation = LW;
                     if(func3==3'b011)  operation = LD;
                     if(func3==3'b100)  operation = LBU;
                     if(func3==3'b101)  operation = LHU;
                     if(func3==3'b110)  operation = LWU;
                   end
      7'b0010011 : begin
                     instruction = I_TYPE;
                     csr_register = INVALID_REG;
                     rd    = msg_array [11:7];
                     rs1   = msg_array [19:15];
                     func3 = msg_array [14:12];
                     immediate = {{20{msg_array[31]}},msg_array[31:20]};
                     if(func3==3'b000) operation = ADDI;
                     if(func3==3'b001) operation = SLLI;
                     if(func3==3'b010) operation = SLTI;
                     if(func3==3'b011) operation = SLTIU;
                     if(func3==3'b100) operation =XORI;
                     if(func3==3'b101 && msg_array[30]==1'b0) operation = SRLI;
                     if(func3==3'b101 && msg_array[30]==1'b1) operation = SRAI;
                     if(func3==3'b110) operation = ORI;
                     if(func3==3'b111) operation = ANDI;
                   end
      7'b0011011 : begin
                     instruction = I_TYPE;
                     csr_register = INVALID_REG;
                     rd    = msg_array [11:7];
                     rs1   = msg_array [19:15];
                     func3 = msg_array [14:12];
                     immediate = {{20{msg_array[31]}},msg_array[31:20]};
                     if(func3==3'b000) operation = ADDIW;
                     if(func3==3'b001) operation = SLLIW;
                     if(func3==3'b101 && msg_array[30]==1'b0) operation = SRLIW;
                     if(func3==3'b101 && msg_array[30]==1'b1) operation = SRAIW;
		   end
      7'b1100111 : begin
                     instruction = I_TYPE;
                     csr_register = INVALID_REG;
                     rd    = msg_array [11:7];
                     rs1   = msg_array [19:15];
                     func3 = msg_array [14:12];
                     immediate = {{20{msg_array[31]}},msg_array[31:20]};
                     if(func3==3'b000) operation = JALR;
                   end


      7'b1110111 : begin                 
                     instruction = I_TYPE;
                     csr_register = INVALID_REG;
                     rd    = msg_array [11:7];
                     rs1   = msg_array [19:15];
                     func3 = msg_array [14:12];
                     immediate = {{20{msg_array[31]}},msg_array[31:20]};
                     if(func3==3'b110) operation = ROLI;
                     if(func3==3'b111) operation = RORI;
                   end
                 
 
                   //---S_TYPE Instruction Unpacking
      7'b0100011 : begin
                     instruction = S_TYPE;
                     csr_register = INVALID_REG;
                     rs1   = msg_array [19:15];
                     rs2   = msg_array [24:20];
                     func3 = msg_array [14:12];
                     immediate = {{20{msg_array[31]}},msg_array[31:25],msg_array[11:7]};
                     if(func3==3'b000) operation = SB;
                     if(func3==3'b001) operation = SH;
                     if(func3==3'b010) operation = SW;
                     if(func3==3'b011) operation = SD;
                   end
                   //---SB_TYPE Instruction Unpacking    
      7'b1100011 : begin
                     instruction = SB_TYPE;
                     csr_register = INVALID_REG;
                     rs1   = msg_array [19:15];
                     rs2   = msg_array [24:20];
                     func3 = msg_array [14:12];
                      immediate = {{19{msg_array[31]}},msg_array[31],msg_array[7],msg_array[30:25],msg_array[11:8],1'b0};     // For PC = PC+4
                     //immediate = {{20{msg_array[31]}},msg_array[31],msg_array[7],msg_array[30:25],msg_array[11:8]};            // For PC = PC+1
                     if(func3==3'b000) operation = BEQ;
                     if(func3==3'b001) operation = BNE;
                     if(func3==3'b100) operation = BLT;
                     if(func3==3'b101) operation = BGE;
                     if(func3==3'b110) operation = BLTU;
                     if(func3==3'b111) operation = BGEU;
                   end
      
                   //---U_TYPE Instruction Decoding
      7'b0110111 : begin
                     instruction = U_TYPE;
                     csr_register = INVALID_REG;
                     rd = msg_array [11:7];
                     immediate = {msg_array[31:12],{12{1'b0}}};
                     operation = LUI;
                   end
      7'b0010111 : begin
                     instruction = U_TYPE;
                     csr_register = INVALID_REG;
                     rd = msg_array [11:7];
                     immediate = {msg_array[31:12],{12{1'b0}}};
                     operation = AUIPC;
                   end

      7'b1011011 : begin                             
                     instruction = U_TYPE;
                     csr_register = INVALID_REG;
                     rd = msg_array [11:7];
                     immediate = {msg_array[31:12],{12{1'b0}}};
                     operation = MVIR;
                   end

      7'b0101011 : begin                              
                     instruction = U_TYPE;
                     csr_register = INVALID_REG;
                     rd = msg_array [11:7];
                     immediate = {msg_array[31:12],{12{1'b0}}};
                     operation = MVIRU;
                   end

                   //---UJ_TYPE Instruction Decoding
      7'b1101111 : begin
                     instruction = UJ_TYPE;
                     csr_register = INVALID_REG;
                     rd = msg_array [11:7];
                     immediate = {{11{msg_array[31]}},msg_array[31],msg_array[19:12],msg_array[20],msg_array[30:21],1'b0};    // For PC = PC + 4
                   //  immediate = {{12{msg_array[31]}},msg_array[31],msg_array[19:12],msg_array[20],msg_array[30:21]};         // For PC = PC + 1
                     operation = JAL;
                   end

      
     
          //CSR_TYPE and CSRI_TYPE
         7'b1110011 : begin                 
                     rd    = msg_array [11:7];
                     rs1   = msg_array [19:15];
                     func3 = msg_array [14:12];
                     csr_addr = {msg_array[31:20]};
                     if(func3==3'b001) 
                         begin operation = CSRRW;   instruction=CSR_TYPE ; end
                     if(func3==3'b010) 
                         begin operation = CSRRS;   instruction=CSR_TYPE ; end
                     if(func3==3'b011)
                         begin operation = CSRRC;   instruction=CSR_TYPE ; end
                     if(func3==3'b101)
                         begin operation = CSRRWI;   instruction=CSRI_TYPE ; end
                     if(func3==3'b110)
                         begin operation = CSRRSI;   instruction=CSRI_TYPE ; end
                     if(func3==3'b111)
                         begin operation = CSRRCI;   instruction=CSRI_TYPE ; end
                     
                     if(func3==3'b000)                        
                       begin
                         if(csr_addr==12'b0011000_00010  && rd ==0 && rs1 ==0) operation = MRET;
                         if(csr_addr==12'b0000001_00010  && rd ==0 && rs1 ==0) operation = EBREAK;
                         if(csr_addr==12'b0000000_00000  && rd ==0 && rs1 ==0) operation = ECALL;
                         instruction = I_TYPE;
                         csr_register = INVALID_REG;
                         immediate =  {msg_array[31:20]};
                       end


                     if(csr_addr == 12'h301) csr_register =  MISA;
                     if(csr_addr == 12'hF11) csr_register =  MVENDORID;
                     if(csr_addr == 12'hF12) csr_register =  MARCHID; 
                     if(csr_addr == 12'hF13) csr_register =  MIMPID; 
                     if(csr_addr == 12'hF14) csr_register =  MHARTID; 
                     if(csr_addr == 12'h300) csr_register =  MSTATUS; 
                     if(csr_addr == 12'h342) csr_register =  MCAUSE; 
                     if(csr_addr == 12'hFC0) csr_register =  MINTSTATUS; 
                     if(csr_addr == 12'h341) csr_register =  MEPC; 
                     if(csr_addr == 12'h304) csr_register =  MIE; 
                     if(csr_addr == 12'h344) csr_register =  MIP; 
                     if(csr_addr == 12'h305) csr_register =  MTVEC; 
                     if(csr_addr == 12'h343) csr_register =  MTVAL; 
                     if(csr_addr == 12'h340) csr_register =  MSCRATCH; 
                     if(csr_addr == 12'hB00) csr_register =  MCYCLE; 
                     if(csr_addr == 12'hB02) csr_register =  MINSTRET;
                     if(csr_addr == 12'h320) csr_register =  MCOUNTERINHIBIT;
                     if(csr_addr == 12'hBC0) csr_register =  MZICBASE;
                     if(csr_addr == 12'hB03) csr_register =  MHPM_COUNTER3	; 
                     if(csr_addr == 12'hB04) csr_register =  MHPM_COUNTER4	;
                     if(csr_addr == 12'hB05) csr_register =  MHPM_COUNTER5	; 
                     if(csr_addr == 12'hB06) csr_register =  MHPM_COUNTER6	;
                     if(csr_addr == 12'hB07) csr_register =  MHPM_COUNTER7	;
                     if(csr_addr == 12'hB08) csr_register =  MHPM_COUNTER8	; 
                     if(csr_addr == 12'hB09) csr_register =  MHPM_COUNTER9	; 
                     if(csr_addr == 12'hB0A) csr_register =  MHPM_COUNTER10	; 
                     if(csr_addr == 12'hB0B) csr_register =  MHPM_COUNTER11	;
                     if(csr_addr == 12'hB0C) csr_register =  MHPM_COUNTER12	; 
                     if(csr_addr == 12'hB0D) csr_register =  MHPM_COUNTER13	;
                     if(csr_addr == 12'hB0E) csr_register =  MHPM_COUNTER14	; 
                     if(csr_addr == 12'hB0F) csr_register =  MHPM_COUNTER15	; 
                     if(csr_addr == 12'hB10) csr_register =  MHPM_COUNTER16	; 
                     if(csr_addr == 12'hB11) csr_register =  MHPM_COUNTER17	;
                     if(csr_addr == 12'hB12) csr_register =  MHPM_COUNTER18	;
                     if(csr_addr == 12'hB13) csr_register =  MHPM_COUNTER19	;
                     if(csr_addr == 12'hB14) csr_register =  MHPM_COUNTER20	; 
                     if(csr_addr == 12'hB15) csr_register =  MHPM_COUNTER21	;
                     if(csr_addr == 12'hB16) csr_register =  MHPM_COUNTER22	;
                     if(csr_addr == 12'hB17) csr_register =  MHPM_COUNTER23	; 
                     if(csr_addr == 12'hB18) csr_register =  MHPM_COUNTER24	; 
                     if(csr_addr == 12'hB19) csr_register =  MHPM_COUNTER25	; 
                     if(csr_addr == 12'hB1A) csr_register =  MHPM_COUNTER26	;
                     if(csr_addr == 12'hB1B) csr_register =  MHPM_COUNTER27	;
                     if(csr_addr == 12'hB1C) csr_register =  MHPM_COUNTER28	; 
                     if(csr_addr == 12'hB1D) csr_register =  MHPM_COUNTER29	;
                     if(csr_addr == 12'hB1E) csr_register =  MHPM_COUNTER30	; 
                     if(csr_addr == 12'hB1F) csr_register =  MHPM_COUNTER31	; 
                     if(csr_addr == 12'h323) csr_register =     MHPM_EVENT3; 
                     if(csr_addr == 12'h324) csr_register =     MHPM_EVENT4;
                     if(csr_addr == 12'h325) csr_register =     MHPM_EVENT5;
                     if(csr_addr == 12'h326) csr_register =     MHPM_EVENT6;
                     if(csr_addr == 12'h327) csr_register =     MHPM_EVENT7;
                     if(csr_addr == 12'h328) csr_register =     MHPM_EVENT8;
                     if(csr_addr == 12'h329) csr_register =     MHPM_EVENT9;
                     if(csr_addr == 12'h32A) csr_register =     MHPM_EVENT10;
                     if(csr_addr == 12'h32B) csr_register =     MHPM_EVENT11;
                     if(csr_addr == 12'h32C) csr_register =     MHPM_EVENT12;
                     if(csr_addr == 12'h32D) csr_register =     MHPM_EVENT13;
                     if(csr_addr == 12'h32E) csr_register =     MHPM_EVENT14; 
                     if(csr_addr == 12'h32F) csr_register =     MHPM_EVENT15;
                     if(csr_addr == 12'h330) csr_register =     MHPM_EVENT16;
                     if(csr_addr == 12'h331) csr_register =     MHPM_EVENT17;
                     if(csr_addr == 12'h332) csr_register =     MHPM_EVENT18;  
                     if(csr_addr == 12'h333) csr_register =     MHPM_EVENT19;
                     if(csr_addr == 12'h334) csr_register =     MHPM_EVENT20; 
                     if(csr_addr == 12'h335) csr_register =     MHPM_EVENT21;
                     if(csr_addr == 12'h336) csr_register =     MHPM_EVENT22;
                     if(csr_addr == 12'h337) csr_register =     MHPM_EVENT23;
                     if(csr_addr == 12'h338) csr_register =     MHPM_EVENT24;
                     if(csr_addr == 12'h339) csr_register =     MHPM_EVENT25;
                     if(csr_addr == 12'h33A) csr_register =     MHPM_EVENT26; 
                     if(csr_addr == 12'h33B) csr_register =     MHPM_EVENT27;
                     if(csr_addr == 12'h33C) csr_register =     MHPM_EVENT28;
                     if(csr_addr == 12'h33D) csr_register =     MHPM_EVENT29; 
                     if(csr_addr == 12'h33E) csr_register =     MHPM_EVENT30;
                     if(csr_addr == 12'h33F) csr_register =     MHPM_EVENT31;
                                                                                   
                   end


      default : begin
                  instruction = INVALID_TYPE;
                  operation = INVALID_OPER;
                  csr_register = INVALID_REG;
                  rd    = '0;
                  rs1   = '0;
                  rs2   = '0;
                  func3 = '0;
                  func7 = '0;
                  immediate = '0;
                end   
    endcase
  end
endfunction : instruction_unpack
	

function string riscv_txn::get_transaction_print();
  string msg_str;
  if(instruction==R_TYPE)
  msg_str=$sformatf("instr = %s opr = %s opcode = 0x%h func3 = 0x%h func7 = 0x%0h rs1 = %0d rs2 = %0d rd = %0d",instruction.name,operation.name, opcode,func3,func7,rs1,rs2,rd);
  if(instruction==I_TYPE)
  msg_str=$sformatf("instr = %s opr = %s opcode = 0x%h func3 = 0x%h immediate = 0x%0h rs1 = %0d rd = %0d",instruction.name,operation.name,opcode,func3,immediate,rs1,rd);
  if(instruction==CSR_TYPE)
  msg_str=$sformatf("instr = %s opr = %s CSR register = %s opcode = 0x%h func3 = 0x%h CSR Address = 0x%0h rs1 = %0d rd = %0d",instruction.name,operation.name,csr_register.name,opcode,func3,csr_addr,rs1,rd);
  if(instruction==CSRI_TYPE)
  msg_str=$sformatf("instr = %s opr = %s CSR register = %s opcode = 0x%h func3 = 0x%h CSR Address = 0x%0h zimm= %0d rd = %0d",instruction.name,operation.name, csr_register.name, opcode,func3,csr_addr,rs1,rd);
  if(instruction==S_TYPE)
  msg_str=$sformatf("instr = %s opr = %s opcode = 0x%h func3 = 0x%h immediate = 0x%0h rs1 = %0d rs2 = %0d",instruction.name,operation.name,opcode,func3,immediate,rs1,rs2);
  if(instruction==SB_TYPE)
  msg_str=$sformatf("instr = %s opr = %s opcode = 0x%h func3 = 0x%h immediate = 0x%0h rs1 = %0d rs2 = %0d",instruction.name,operation.name,opcode,func3,immediate,rs1,rs2);
  if(instruction==U_TYPE)
  msg_str=$sformatf("instr = %s opr = %s opcode = 0x%h immediate = 0x%0h rd = %0d",instruction.name,operation.name,opcode,immediate,rd);
  if(instruction==UJ_TYPE)
  msg_str=$sformatf("instr = %s opr = %s opcode = 0x%h immediate = 0x%0h rd = %0d",instruction.name,operation.name,opcode,immediate,rd);
  if(instruction==INVALID_TYPE)
  msg_str=$sformatf("instr = %s opr = %s opcode = 0x%h func3 = 0x%h func7 = 0x%0h rs1 = %0d rs2 = %0d rd = %0d",instruction.name,operation.name,opcode,func3,func7,rs1,rs2,rd);
  return(msg_str);
endfunction : get_transaction_print
