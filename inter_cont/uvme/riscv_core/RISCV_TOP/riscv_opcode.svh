/************************************************************
Filename    : riscv_opcode.svh 
Description : instruction type and operation declaration

*************************************************************/

typedef enum
  {
    R_TYPE,
    I_TYPE,
    S_TYPE,
    SB_TYPE,
    UJ_TYPE,
    U_TYPE,
    CSR_TYPE,
    CSRI_TYPE,
    INVALID_TYPE      // for invalid opcode
  }INSTRUCTION_TYPE;

typedef enum 
  {

//--- R_TYPE----//
    ADD,SUB,SLL,SRL,SRA,AND,OR,XOR,SLT,SLTU,ADDW,SUBW,SLLW,SRLW,SRAW,MUL,MULH,MULHU,MULHSU,DIV,DIVU,REM,REMU,

//---I_TYPE----//   
    ADDI,SLLI,SRLI,SRAI,ANDI,ORI,XORI,SLTI,SLTIU,ADDIW,SRLIW,SLLIW,SRAIW,LB,LH,LW,LD,LBU,LHU,LWU,JALR,MRET,ECALL,EBREAK,
    
//---S_TYPE----//
    SB,SH,SW,SD,

//---SB_FORMAT----//    
    BEQ,BNE,BGE,BGEU,BLT,BLTU,

//---U_TYPE-----//
    LUI,AUIPC,

//---UJ_TYPE-----//
    JAL,

//--- NEW instruction--
    
    CGT,CGTE,CGTU,CGTEU,CLT,CLTE,CLTU,CLTEU,CEQ,CNE,ROL,ROR,ROLI,RORI,MVIR,MVIRU,
    MULW,DIVW  ,DIVUW ,REMW ,REMUW, 

//--- CSR_TYPE --
    CSRRW,CSRRS,CSRRC,
    
//---CSRI_TYPE
    CSRRWI,CSRRSI,CSRRCI,
  
//-----------

  INVALID_OPER       // For invalid opcode
  
  }OPERATION;

typedef enum
  {
    MISA,
    MVENDORID,
    MARCHID, 
    MIMPID,
    MHARTID,
    MSTATUS,
    MCAUSE,
    MINTSTATUS,
    MEPC,
    MIE,
    MIP, 
    MTVEC,
    MTVAL,
    MSCRATCH,
    MCYCLE,
    MINSTRET,
    MZICBASE,
    MCOUNTERINHIBIT,
    MHPM_COUNTER3	,
    MHPM_COUNTER4	,
    MHPM_COUNTER5	,
    MHPM_COUNTER6	,
    MHPM_COUNTER7	,
    MHPM_COUNTER8	,
    MHPM_COUNTER9	,
    MHPM_COUNTER10	,
    MHPM_COUNTER11	,
    MHPM_COUNTER12	,
    MHPM_COUNTER13	,
    MHPM_COUNTER14	,
    MHPM_COUNTER15	,
    MHPM_COUNTER16	,
    MHPM_COUNTER17	,
    MHPM_COUNTER18	,
    MHPM_COUNTER19	,
    MHPM_COUNTER20	,
    MHPM_COUNTER21	,
    MHPM_COUNTER22	,
    MHPM_COUNTER23	,
    MHPM_COUNTER24	,
    MHPM_COUNTER25	,
    MHPM_COUNTER26	,
    MHPM_COUNTER27	,
    MHPM_COUNTER28	,
    MHPM_COUNTER29	,
    MHPM_COUNTER30	,
    MHPM_COUNTER31	,
    MHPM_EVENT3,     
    MHPM_EVENT4,
    MHPM_EVENT5,
    MHPM_EVENT6,
    MHPM_EVENT7,
    MHPM_EVENT8,
    MHPM_EVENT9,
    MHPM_EVENT10,
    MHPM_EVENT11,
    MHPM_EVENT12,
    MHPM_EVENT13,
    MHPM_EVENT14,
    MHPM_EVENT15,
    MHPM_EVENT16,
    MHPM_EVENT17,
    MHPM_EVENT18,
    MHPM_EVENT19,
    MHPM_EVENT20,
    MHPM_EVENT21,
    MHPM_EVENT22,
    MHPM_EVENT23,
    MHPM_EVENT24,
    MHPM_EVENT25,
    MHPM_EVENT26,
    MHPM_EVENT27,
    MHPM_EVENT28,
    MHPM_EVENT29,
    MHPM_EVENT30,
    MHPM_EVENT31,
    
    INVALID_REG     // for invalid csr register
  }CSR_REG ;


