//////////////////////////// MUL ///////////////////////////////////

////////////////////// Part 1, 2, 3, 4 //////////////////////////////////

##################################################################################################################################################### 
####################      This is the library for providing assembly level functions used by various test applications.      ######################## 
##########################################                       MUL  ISA Test Cases                    #################################### 
##################################################################################################################################################### 


####################################################################################### 
##############################     NORMAL MUL TEST CASES      ######################### 
####################################################################################### 


.global _MUL_TEST_U8U8_ 
.global _MUL_TEST_U8U16_ 
.global _MUL_TEST_U8U32_ 
.global _MUL_TEST_U8S8_ 
.global _MUL_TEST_U8S16_ 
.global _MUL_TEST_U8S32_ 
.global _MUL_TEST_U16U8_ 
.global _MUL_TEST_U16U16_ 
.global _MUL_TEST_U16U32_ 
.global _MUL_TEST_U16S8_ 
.global _MUL_TEST_U16S16_ 
.global _MUL_TEST_U16S32_ 
.global _MUL_TEST_U32U8_ 
.global _MUL_TEST_U32U16_ 
.global _MUL_TEST_U32U32_ 
.global _MUL_TEST_U32S8_ 
.global _MUL_TEST_U32S16_ 
.global _MUL_TEST_U32S32_ 
.global _MUL_TEST_S8U8_ 
.global _MUL_TEST_S8U16_ 
.global _MUL_TEST_S8U32_ 
.global _MUL_TEST_S8S8_ 
.global _MUL_TEST_S8S16_ 
.global _MUL_TEST_S8S32_ 
.global _MUL_TEST_S16U8_ 
.global _MUL_TEST_S16U16_ 
.global _MUL_TEST_S16U32_ 
.global _MUL_TEST_S16S8_ 
.global _MUL_TEST_S16S16_ 
.global _MUL_TEST_S16S32_ 
.global _MUL_TEST_S32U8_ 
.global _MUL_TEST_S32U16_ 
.global _MUL_TEST_S32U32_ 
.global _MUL_TEST_S32S8_ 
.global _MUL_TEST_S32S16_ 
.global _MUL_TEST_S32S32_ 

####################################################################################### 
##############################     Compliannce MUL TEST CASES      ######################### 
####################################################################################### 


// MUL_TEST_SRC_EQ_DEST testcase for uint8_t, int8_t, uint16_t, int16_t, uint32_t and int32_t

.global _MUL_TEST_U8SRC1_EQ_DEST_      
.global _MUL_TEST_U8SRC2_EQ_DEST_      
.global _MUL_TEST_U8SRC12_EQ_DEST_      
.global _MUL_TEST_U16SRC1_EQ_DEST_      
.global _MUL_TEST_U16SRC2_EQ_DEST_      
.global _MUL_TEST_U16SRC12_EQ_DEST_      
.global _MUL_TEST_U32SRC1_EQ_DEST_      
.global _MUL_TEST_U32SRC2_EQ_DEST_      
.global _MUL_TEST_U32SRC12_EQ_DEST_      
.global _MUL_TEST_S8SRC1_EQ_DEST_      
.global _MUL_TEST_S8SRC2_EQ_DEST_      
.global _MUL_TEST_S8SRC12_EQ_DEST_      
.global _MUL_TEST_S16SRC1_EQ_DEST_      
.global _MUL_TEST_S16SRC2_EQ_DEST_      
.global _MUL_TEST_S16SRC12_EQ_DEST_      
.global _MUL_TEST_S32SRC1_EQ_DEST_      
.global _MUL_TEST_S32SRC2_EQ_DEST_      
.global _MUL_TEST_S32SRC12_EQ_DEST_      

// MUL_TEST_ZERO_SRC and MUL_TEST_ZERO_DEST testcase for uint8_t, int8_t, uint16_t, int16_t, uint32_t and int32_t

.global _MUL_TEST_U8ZEROSRC1_      
.global _MUL_TEST_U8ZEROSRC2_      
.global _MUL_TEST_U8ZEROSRC12_      
.global _MUL_TEST_U8ZERODEST_      
.global _MUL_TEST_U16ZEROSRC1_      
.global _MUL_TEST_U16ZEROSRC2_      
.global _MUL_TEST_U16ZEROSRC12_      
.global _MUL_TEST_U16ZERODEST_      
.global _MUL_TEST_U32ZEROSRC1_      
.global _MUL_TEST_U32ZEROSRC2_      
.global _MUL_TEST_U32ZEROSRC12_      
.global _MUL_TEST_U32ZERODEST_      
.global _MUL_TEST_S8ZEROSRC1_      
.global _MUL_TEST_S8ZEROSRC2_      
.global _MUL_TEST_S8ZEROSRC12_      
.global _MUL_TEST_S8ZERODEST_      
.global _MUL_TEST_S16ZEROSRC1_      
.global _MUL_TEST_S16ZEROSRC2_      
.global _MUL_TEST_S16ZEROSRC12_      
.global _MUL_TEST_S16ZERODEST_      
.global _MUL_TEST_S32ZEROSRC1_      
.global _MUL_TEST_S32ZEROSRC2_      
.global _MUL_TEST_S32ZEROSRC12_      
.global _MUL_TEST_S32ZERODEST_      

// MUL_TEST_SRC_BYPASS and MUL_TEST_DEST_BYPASS testcase for uint8_t, int8_t, uint16_t, int16_t, uint32_t and int32_t

.global _MUL_TEST_U8SRC12_BYPASS_      
.global _MUL_TEST_U8SRC21_BYPASS_      
.global _MUL_TEST_U8DEST_BYPASS_      
.global _MUL_TEST_U16SRC12_BYPASS_      
.global _MUL_TEST_U16SRC21_BYPASS_      
.global _MUL_TEST_U16DEST_BYPASS_      
.global _MUL_TEST_U32SRC12_BYPASS_      
.global _MUL_TEST_U32SRC21_BYPASS_      
.global _MUL_TEST_U32DEST_BYPASS_      
.global _MUL_TEST_S8SRC12_BYPASS_      
.global _MUL_TEST_S8SRC21_BYPASS_      
.global _MUL_TEST_S8DEST_BYPASS_      
.global _MUL_TEST_S16SRC12_BYPASS_      
.global _MUL_TEST_S16SRC21_BYPASS_      
.global _MUL_TEST_S16DEST_BYPASS_      
.global _MUL_TEST_S32SRC12_BYPASS_      
.global _MUL_TEST_S32SRC21_BYPASS_      
.global _MUL_TEST_S32DEST_BYPASS_      


// No operation definition macros

#define TEST_INSERT_NOPS_0
#define TEST_INSERT_NOPS_1  nop; TEST_INSERT_NOPS_0
#define TEST_INSERT_NOPS_2  nop; TEST_INSERT_NOPS_1
#define TEST_INSERT_NOPS_3  nop; TEST_INSERT_NOPS_2
#define TEST_INSERT_NOPS_4  nop; TEST_INSERT_NOPS_3
#define TEST_INSERT_NOPS_5  nop; TEST_INSERT_NOPS_4
#define TEST_INSERT_NOPS_6  nop; TEST_INSERT_NOPS_5
#define TEST_INSERT_NOPS_7  nop; TEST_INSERT_NOPS_6
#define TEST_INSERT_NOPS_8  nop; TEST_INSERT_NOPS_7
#define TEST_INSERT_NOPS_9  nop; TEST_INSERT_NOPS_8
#define TEST_INSERT_NOPS_10  nop; TEST_INSERT_NOPS_9
#define bit_32


_MUL_TEST_U8U8_: 
       lbu       a5, 0(a0)               # LBU into a5 from the address strored at a0 (op1)
       lbu       a6, 0(a1)               # LBU into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sh       a5, 0(a2)                 # The SB result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_U8U16_: 
       lbu       a5, 0(a0)               # LBU into a5 from the address strored at a0 (op1)
       lhu       a6, 0(a1)               # LHU into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SB result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_U8U32_: 
       lbu       a5, 0(a0)               # LBU into a5 from the address strored at a0 (op1)
       lw       a6, 0(a1)               # LW into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SB result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_U8S8_: 
       lbu       a5, 0(a0)               # LBU into a5 from the address strored at a0 (op1)
       lb       a6, 0(a1)               # LB into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sh       a5, 0(a2)                 # The SB result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_U8S16_: 
       lbu       a5, 0(a0)               # LBU into a5 from the address strored at a0 (op1)
       lh       a6, 0(a1)               # LH into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SB result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_U8S32_: 
       lbu       a5, 0(a0)               # LBU into a5 from the address strored at a0 (op1)
       lw       a6, 0(a1)               # LW into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SB result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_U16U8_: 
       lhu       a5, 0(a0)               # LHU into a5 from the address strored at a0 (op1)
       lbu       a6, 0(a1)               # LBU into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SH result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_U16U16_: 
       lhu       a5, 0(a0)               # LHU into a5 from the address strored at a0 (op1)
       lhu       a6, 0(a1)               # LHU into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SH result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_U16U32_: 
       lhu       a5, 0(a0)               # LHU into a5 from the address strored at a0 (op1)
       lw       a6, 0(a1)               # LW into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SH result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_U16S8_: 
       lhu       a5, 0(a0)               # LHU into a5 from the address strored at a0 (op1)
       lb       a6, 0(a1)               # LB into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SH result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_U16S16_: 
       lhu       a5, 0(a0)               # LHU into a5 from the address strored at a0 (op1)
       lh       a6, 0(a1)               # LH into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SH result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_U16S32_: 
       lhu       a5, 0(a0)               # LHU into a5 from the address strored at a0 (op1)
       lw       a6, 0(a1)               # LW into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SH result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_U32U8_: 
       lw       a5, 0(a0)               # LW into a5 from the address strored at a0 (op1)
       lbu       a6, 0(a1)               # LBU into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SW result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_U32U16_: 
       lw       a5, 0(a0)               # LW into a5 from the address strored at a0 (op1)
       lhu       a6, 0(a1)               # LHU into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SW result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_U32U32_: 
       lw       a5, 0(a0)               # LW into a5 from the address strored at a0 (op1)
       lw       a6, 0(a1)               # LW into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SW result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_U32S8_: 
       lw       a5, 0(a0)               # LW into a5 from the address strored at a0 (op1)
       lb       a6, 0(a1)               # LB into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SW result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_U32S16_: 
       lw       a5, 0(a0)               # LW into a5 from the address strored at a0 (op1)
       lh       a6, 0(a1)               # LH into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SW result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_U32S32_: 
       lw       a5, 0(a0)               # LW into a5 from the address strored at a0 (op1)
       lw       a6, 0(a1)               # LW into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SW result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S8U8_: 
       lb       a5, 0(a0)               # LB into a5 from the address strored at a0 (op1)
       lbu       a6, 0(a1)               # LBU into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sh       a5, 0(a2)                 # The SB result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S8U16_: 
       lb       a5, 0(a0)               # LB into a5 from the address strored at a0 (op1)
       lhu       a6, 0(a1)               # LHU into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SB result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S8U32_: 
       lb       a5, 0(a0)               # LB into a5 from the address strored at a0 (op1)
       lw       a6, 0(a1)               # LW into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SB result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S8S8_: 
       lb       a5, 0(a0)               # LB into a5 from the address strored at a0 (op1)
       lb       a6, 0(a1)               # LB into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sh       a5, 0(a2)                 # The SB result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S8S16_: 
       lb       a5, 0(a0)               # LB into a5 from the address strored at a0 (op1)
       lh       a6, 0(a1)               # LH into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SB result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S8S32_: 
       lb       a5, 0(a0)               # LB into a5 from the address strored at a0 (op1)
       lw       a6, 0(a1)               # LW into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SB result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S16U8_: 
       lh       a5, 0(a0)               # LH into a5 from the address strored at a0 (op1)
       lbu       a6, 0(a1)               # LBU into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SH result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S16U16_: 
       lh       a5, 0(a0)               # LH into a5 from the address strored at a0 (op1)
       lhu       a6, 0(a1)               # LHU into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SH result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S16U32_: 
       lh       a5, 0(a0)               # LH into a5 from the address strored at a0 (op1)
       lw       a6, 0(a1)               # LW into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SH result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S16S8_: 
       lh       a5, 0(a0)               # LH into a5 from the address strored at a0 (op1)
       lb       a6, 0(a1)               # LB into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SH result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S16S16_: 
       lh       a5, 0(a0)               # LH into a5 from the address strored at a0 (op1)
       lh       a6, 0(a1)               # LH into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SH result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S16S32_: 
       lh       a5, 0(a0)               # LH into a5 from the address strored at a0 (op1)
       lw       a6, 0(a1)               # LW into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SH result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S32U8_: 
       lw       a5, 0(a0)               # LW into a5 from the address strored at a0 (op1)
       lbu       a6, 0(a1)               # LBU into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SW result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S32U16_: 
       lw       a5, 0(a0)               # LW into a5 from the address strored at a0 (op1)
       lhu       a6, 0(a1)               # LHU into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SW result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S32U32_: 
       lw       a5, 0(a0)               # LW into a5 from the address strored at a0 (op1)
       lw       a6, 0(a1)               # LW into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SW result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S32S8_: 
       lw       a5, 0(a0)               # LW into a5 from the address strored at a0 (op1)
       lb       a6, 0(a1)               # LB into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SW result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S32S16_: 
       lw       a5, 0(a0)               # LW into a5 from the address strored at a0 (op1)
       lh       a6, 0(a1)               # LH into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SW result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return

_MUL_TEST_S32S32_: 
       lw       a5, 0(a0)               # LW into a5 from the address strored at a0 (op1)
       lw       a6, 0(a1)               # LW into a6 from the address strored at a1 (op2)     
       mul       a5, a5, a6                # MUL using MUL and store result into a5
       sw       a5, 0(a2)                 # The SW result stored back to variable    
       add       a0, x0, a5              # Set the return value
       jr        ra                      # return


######################################## COMPLIANCE TEST CASES ######################################################

// PART 5

//********************************* MUL_TEST_SRC1_EQ_DEST ************************/
_MUL_TEST_U8SRC1_EQ_DEST_:
	lbu		a5, 0(a0)             
	lbu		a6, 0(a1)          
	mul		a5, a5, a6      
	sh		a5,0(a2)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_U16SRC1_EQ_DEST_:
	lhu		a5, 0(a0)             
	lhu		a6, 0(a1)          
	mul		a5, a5, a6      
	sw		a5,0(a2)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_U32SRC1_EQ_DEST_:
	lw		a5, 0(a0)             
	lw		a6, 0(a1)          
	mul		a5, a5, a6      
	sw		a5,0(a2)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_S8SRC1_EQ_DEST_:
	lb		a5, 0(a0)             
	lb		a6, 0(a1)          
	mul		a5, a5, a6      
	sh		a5,0(a2)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_S16SRC1_EQ_DEST_:
	lh		a5, 0(a0)             
	lh		a6, 0(a1)          
	mul		a5, a5, a6      
	sw		a5,0(a2)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_S32SRC1_EQ_DEST_:
	lw		a5, 0(a0)             
	lw		a6, 0(a1)          
	mul		a5, a5, a6      
	sw		a5,0(a2)              
	mul 		a0, x0, a5        
	jr  	ra          


//********************************* MUL_TEST_SRC2_EQ_DEST ************************/
_MUL_TEST_U8SRC2_EQ_DEST_:
	lbu		a5, 0(a0)             
	lbu		a6, 0(a1)          
	mul		a6, a5, a6      
	sh		a6,0(a2)              
	mul 		a0, x0, a6        
	jr  	ra          

_MUL_TEST_U16SRC2_EQ_DEST_:
	lhu		a5, 0(a0)             
	lhu		a6, 0(a1)          
	mul		a6, a5, a6      
	sw		a6,0(a2)              
	mul 		a0, x0, a6        
	jr  	ra          

_MUL_TEST_U32SRC2_EQ_DEST_:
	lw		a5, 0(a0)             
	lw		a6, 0(a1)          
	mul		a6, a5, a6      
	sw		a6,0(a2)              
	mul 		a0, x0, a6        
	jr  	ra          

_MUL_TEST_S8SRC2_EQ_DEST_:
	lb		a5, 0(a0)             
	lb		a6, 0(a1)          
	mul		a6, a5, a6      
	sh		a6,0(a2)              
	mul 		a0, x0, a6        
	jr  	ra          

_MUL_TEST_S16SRC2_EQ_DEST_:
	lh		a5, 0(a0)             
	lh		a6, 0(a1)          
	mul		a6, a5, a6      
	sw		a6,0(a2)              
	mul 		a0, x0, a6        
	jr  	ra          

_MUL_TEST_S32SRC2_EQ_DEST_:
	lw		a5, 0(a0)             
	lw		a6, 0(a1)          
	mul		a6, a5, a6      
	sw		a6,0(a2)              
	mul 		a0, x0, a6        
	jr  	ra          


//********************************* MUL_TEST_SRC12_EQ_DEST ************************/
_MUL_TEST_U8SRC12_EQ_DEST_:
	lbu		a5, 0(a0)             
	mul		a5,a5,a5      
	sh		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_U16SRC12_EQ_DEST_:
	lhu		a5, 0(a0)             
	mul		a5,a5,a5      
	sw		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_U32SRC12_EQ_DEST_:
	lw		a5, 0(a0)             
	mul		a5,a5,a5      
	sw		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_S8SRC12_EQ_DEST_:
	lb		a5, 0(a0)             
	mul		a5,a5,a5      
	sh		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_S16SRC12_EQ_DEST_:
	lh		a5, 0(a0)             
	mul		a5,a5,a5      
	sw		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_S32SRC12_EQ_DEST_:
	lw		a5, 0(a0)             
	mul		a5,a5,a5      
	sw		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          

//********************************* MUL_TEST_ZEROSRC1 ************************/
_MUL_TEST_U8ZEROSRC1_:
	lbu		a5, 0(a0)             
	mul		a5, x0, a5      
	sh		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_U16ZEROSRC1_:
	lhu		a5, 0(a0)             
	mul		a5, x0, a5      
	sw		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_U32ZEROSRC1_:
	lw		a5, 0(a0)             
	mul		a5, x0, a5      
	sw		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_S8ZEROSRC1_:
	lb		a5, 0(a0)             
	mul		a5, x0, a5      
	sh		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_S16ZEROSRC1_:
	lh		a5, 0(a0)             
	mul		a5, x0, a5      
	sw		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_S32ZEROSRC1_:
	lw		a5, 0(a0)             
	mul		a5, x0, a5      
	sw		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          


//********************************* MUL_TEST_ZEROSRC2 ************************/
_MUL_TEST_U8ZEROSRC2_:
	lbu		a5, 0(a0)             
	mul		a5, a5, x0      
	sh		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_U16ZEROSRC2_:
	lhu		a5, 0(a0)             
	mul		a5, a5, x0      
	sw		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_U32ZEROSRC2_:
	lw		a5, 0(a0)             
	mul		a5, a5, x0      
	sw		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_S8ZEROSRC2_:
	lb		a5, 0(a0)             
	mul		a5, a5, x0      
	sh		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_S16ZEROSRC2_:
	lh		a5, 0(a0)             
	mul		a5, a5, x0      
	sw		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          

_MUL_TEST_S32ZEROSRC2_:
	lw		a5, 0(a0)             
	mul		a5, a5, x0      
	sw		a5,0(a1)              
	mul 		a0, x0, a5        
	jr  	ra          


//********************************* MUL_TEST_ZEROSRC12 ************************/
_MUL_TEST_U8ZEROSRC12_:
	mul		a5, x0, x0      
	sh		a5,0(a0)              
	mul 		a0, a5, x0        
	jr  	ra          

_MUL_TEST_U16ZEROSRC12_:
	mul		a5, x0, x0      
	sw		a5,0(a0)              
	mul 		a0, a5, x0        
	jr  	ra          

_MUL_TEST_U32ZEROSRC12_:
	mul		a5, x0, x0      
	sw		a5,0(a0)              
	mul 		a0, a5, x0        
	jr  	ra          

_MUL_TEST_S8ZEROSRC12_:
	mul		a5, x0, x0      
	sh		a5,0(a0)              
	mul 		a0, a5, x0        
	jr  	ra          

_MUL_TEST_S16ZEROSRC12_:
	mul		a5, x0, x0      
	sw		a5,0(a0)              
	mul 		a0, a5, x0        
	jr  	ra          

_MUL_TEST_S32ZEROSRC12_:
	mul		a5, x0, x0      
	sw		a5,0(a0)              
	mul 		a0, a5, x0        
	jr  	ra          


//********************************* MUL_TEST_ZERODEST ************************/
_MUL_TEST_U8ZERODEST_:
	lbu		a5, 0(a0)             
	lbu		a6, 0(a1)          
	mul		x0, a5, a6      
	sh		x0,0(a2)              
	mul 		a0, x0, x0        
	jr  	ra          

_MUL_TEST_U16ZERODEST_:
	lhu		a5, 0(a0)             
	lhu		a6, 0(a1)          
	mul		x0, a5, a6      
	sw		x0,0(a2)              
	mul 		a0, x0, x0        
	jr  	ra          

_MUL_TEST_U32ZERODEST_:
	lw		a5, 0(a0)             
	lw		a6, 0(a1)          
	mul		x0, a5, a6      
	sw		x0,0(a2)              
	mul 		a0, x0, x0        
	jr  	ra          

_MUL_TEST_S8ZERODEST_:
	lb		a5, 0(a0)             
	lb		a6, 0(a1)          
	mul		x0, a5, a6      
	sh		x0,0(a2)              
	mul 		a0, x0, x0        
	jr  	ra          

_MUL_TEST_S16ZERODEST_:
	lh		a5, 0(a0)             
	lh		a6, 0(a1)          
	mul		x0, a5, a6      
	sw		x0,0(a2)              
	mul 		a0, x0, x0        
	jr  	ra          

_MUL_TEST_S32ZERODEST_:
	lw		a5, 0(a0)             
	lw		a6, 0(a1)          
	mul		x0, a5, a6      
	sw		x0,0(a2)              
	mul 		a0, x0, x0        
	jr  	ra          


//********************************* MUL_TEST_DEST_BYPASS ************************/
_MUL_TEST_U8DEST_BYPASS_:
		li	 	 x4, 0		      
	1:	lbu	 	 a5, 0(a0)             
		lbu	 	 a6, 0(a1)          
		mul	 	 a7, a5, a6  
		TEST_INSERT_NOPS_2    
	sh		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		

_MUL_TEST_U16DEST_BYPASS_:
		li	 	 x4, 0		      
	1:	lhu	 	 a5, 0(a0)             
		lhu	 	 a6, 0(a1)          
		mul	 	 a7, a5, a6  
		TEST_INSERT_NOPS_2    
	sw		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		

_MUL_TEST_U32DEST_BYPASS_:
		li	 	 x4, 0		      
	1:	lw	 	 a5, 0(a0)             
		lw	 	 a6, 0(a1)          
		mul	 	 a7, a5, a6  
		TEST_INSERT_NOPS_2    
	sw		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		

_MUL_TEST_S8DEST_BYPASS_:
		li	 	 x4, 0		      
	1:	lb	 	 a5, 0(a0)             
		lb	 	 a6, 0(a1)          
		mul	 	 a7, a5, a6  
		TEST_INSERT_NOPS_2    
	sh		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		

_MUL_TEST_S16DEST_BYPASS_:
		li	 	 x4, 0		      
	1:	lh	 	 a5, 0(a0)             
		lh	 	 a6, 0(a1)          
		mul	 	 a7, a5, a6  
		TEST_INSERT_NOPS_2    
	sw		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		

_MUL_TEST_S32DEST_BYPASS_:
		li	 	 x4, 0		      
	1:	lw	 	 a5, 0(a0)             
		lw	 	 a6, 0(a1)          
		mul	 	 a7, a5, a6  
		TEST_INSERT_NOPS_2    
	sw		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		


//********************************* MUL_TEST_SRC12_BYPASS ************************/
_MUL_TEST_U8SRC12_BYPASS_:
		li	 	 x4, 0		      
	1:	lbu	 	 a5, 0(a0)             
		TEST_INSERT_NOPS_1    
		lbu	 	 a6, 0(a1)          
		TEST_INSERT_NOPS_2    
		mul	 	 a7, a5, a6  
	sh		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		

_MUL_TEST_U16SRC12_BYPASS_:
		li	 	 x4, 0		      
	1:	lhu	 	 a5, 0(a0)             
		TEST_INSERT_NOPS_1    
		lhu	 	 a6, 0(a1)          
		TEST_INSERT_NOPS_2    
		mul	 	 a7, a5, a6  
	sw		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		

_MUL_TEST_U32SRC12_BYPASS_:
		li	 	 x4, 0		      
	1:	lw	 	 a5, 0(a0)             
		TEST_INSERT_NOPS_1    
		lw	 	 a6, 0(a1)          
		TEST_INSERT_NOPS_2    
		mul	 	 a7, a5, a6  
	sw		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		

_MUL_TEST_S8SRC12_BYPASS_:
		li	 	 x4, 0		      
	1:	lb	 	 a5, 0(a0)             
		TEST_INSERT_NOPS_1    
		lb	 	 a6, 0(a1)          
		TEST_INSERT_NOPS_2    
		mul	 	 a7, a5, a6  
	sh		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		

_MUL_TEST_S16SRC12_BYPASS_:
		li	 	 x4, 0		      
	1:	lh	 	 a5, 0(a0)             
		TEST_INSERT_NOPS_1    
		lh	 	 a6, 0(a1)          
		TEST_INSERT_NOPS_2    
		mul	 	 a7, a5, a6  
	sw		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		

_MUL_TEST_S32SRC12_BYPASS_:
		li	 	 x4, 0		      
	1:	lw	 	 a5, 0(a0)             
		TEST_INSERT_NOPS_1    
		lw	 	 a6, 0(a1)          
		TEST_INSERT_NOPS_2    
		mul	 	 a7, a5, a6  
	sw		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		


//********************************* MUL_TEST_SRC21_BYPASS ************************/
_MUL_TEST_U8SRC21_BYPASS_:
		li	 	 x4, 0		      
	1:	lbu	 	 a6, 0(a1)             
		TEST_INSERT_NOPS_2    
		lbu	 	 a5, 0(a0)          
		TEST_INSERT_NOPS_1    
		mul	 	 a7, a5, a6  
	sh		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		

_MUL_TEST_U16SRC21_BYPASS_:
		li	 	 x4, 0		      
	1:	lhu	 	 a6, 0(a1)             
		TEST_INSERT_NOPS_2    
		lhu	 	 a5, 0(a0)          
		TEST_INSERT_NOPS_1    
		mul	 	 a7, a5, a6  
	sw		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		

_MUL_TEST_U32SRC21_BYPASS_:
		li	 	 x4, 0		      
	1:	lw	 	 a6, 0(a1)             
		TEST_INSERT_NOPS_2    
		lw	 	 a5, 0(a0)          
		TEST_INSERT_NOPS_1    
		mul	 	 a7, a5, a6  
	sw		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		

_MUL_TEST_S8SRC21_BYPASS_:
		li	 	 x4, 0		      
	1:	lb	 	 a6, 0(a1)             
		TEST_INSERT_NOPS_2    
		lb	 	 a5, 0(a0)          
		TEST_INSERT_NOPS_1    
		mul	 	 a7, a5, a6  
	sh		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		

_MUL_TEST_S16SRC21_BYPASS_:
		li	 	 x4, 0		      
	1:	lh	 	 a6, 0(a1)             
		TEST_INSERT_NOPS_2    
		lh	 	 a5, 0(a0)          
		TEST_INSERT_NOPS_1    
		mul	 	 a7, a5, a6  
	sw		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		

_MUL_TEST_S32SRC21_BYPASS_:
		li	 	 x4, 0		      
	1:	lw	 	 a6, 0(a1)             
		TEST_INSERT_NOPS_2    
		lw	 	 a5, 0(a0)          
		TEST_INSERT_NOPS_1    
		mul	 	 a7, a5, a6  
	sw		 a7, 0(a2)              
		addi 	 	 x4, x4, 1		  
		li	 	 x5, 2		      
		bne  	 x4, x5, 1b	  
		mul  	 a0, x0, a7    
		jr   	 ra		



