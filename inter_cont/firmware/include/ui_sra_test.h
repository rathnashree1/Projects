/*
**
*******************************************************************************
**
** Header file for creating I-Type and U-Type tests
**
** Usage : #include "ui_sra_test.h"
*******************************************************************************
*/

#ifndef UI_SRA_TEST_H
#define UI_SRA_TEST_H

#ifdef SPIKE_RUN
#include "data.h"               /*!< Testbench created data */
#endif


void test_srai_u64_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SRAI_INSN_I_SPIKE(srai,op1,45,result,exp_result,testnumber,uint64_t,int64_t);
	SRAI_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint64_t);} 
	testnumber++;
{	TEST_SRAI_INSN_I_SPIKE(srai,op1,11,result,exp_result,testnumber,uint64_t,int64_t);
	SRAI_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint64_t);} 
	testnumber++;
{	TEST_SRAI_INSN_I_SPIKE(srai,op1,55,result,exp_result,testnumber,uint64_t,int64_t);
	SRAI_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint64_t);} 
	testnumber++;
{	TEST_SRAI_INSN_I_SPIKE(srai,op1,34,result,exp_result,testnumber,uint64_t,int64_t);
	SRAI_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint64_t);} 
	testnumber++;
{	TEST_SRAI_INSN_I_SPIKE(srai,op1,42,result,exp_result,testnumber,uint64_t,int64_t);
	SRAI_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint64_t);} 
	testnumber++;
#else
{	TEST_SRAI_INSN_I(MAILBOX1,srai,op1,45,result,testnumber,uint64_t,int64_t);}
	testnumber++;
{	TEST_SRAI_INSN_I(MAILBOX1,srai,op1,11,result,testnumber,uint64_t,int64_t);}
	testnumber++;
{	TEST_SRAI_INSN_I(MAILBOX1,srai,op1,55,result,testnumber,uint64_t,int64_t);}
	testnumber++;
{	TEST_SRAI_INSN_I(MAILBOX1,srai,op1,34,result,testnumber,uint64_t,int64_t);}
	testnumber++;
{	TEST_SRAI_INSN_I(MAILBOX1,srai,op1,42,result,testnumber,uint64_t,int64_t);}
	testnumber++;
#endif
}



void test_srai_s64_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SRAI_INSN_I_SPIKE(srai,op1,25,result,exp_result,testnumber,int64_t,int64_t);
	SRAI_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int64_t);} 
	testnumber++;
{	TEST_SRAI_INSN_I_SPIKE(srai,op1,22,result,exp_result,testnumber,int64_t,int64_t);
	SRAI_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int64_t);} 
	testnumber++;
{	TEST_SRAI_INSN_I_SPIKE(srai,op1,14,result,exp_result,testnumber,int64_t,int64_t);
	SRAI_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int64_t);} 
	testnumber++;
{	TEST_SRAI_INSN_I_SPIKE(srai,op1,54,result,exp_result,testnumber,int64_t,int64_t);
	SRAI_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int64_t);} 
	testnumber++;
{	TEST_SRAI_INSN_I_SPIKE(srai,op1,44,result,exp_result,testnumber,int64_t,int64_t);
	SRAI_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int64_t);} 
	testnumber++;
#else
{	TEST_SRAI_INSN_I(MAILBOX1,srai,op1,25,result,testnumber,int64_t,int64_t);}
	testnumber++;
{	TEST_SRAI_INSN_I(MAILBOX1,srai,op1,22,result,testnumber,int64_t,int64_t);}
	testnumber++;
{	TEST_SRAI_INSN_I(MAILBOX1,srai,op1,14,result,testnumber,int64_t,int64_t);}
	testnumber++;
{	TEST_SRAI_INSN_I(MAILBOX1,srai,op1,54,result,testnumber,int64_t,int64_t);}
	testnumber++;
{	TEST_SRAI_INSN_I(MAILBOX1,srai,op1,44,result,testnumber,int64_t,int64_t);}
	testnumber++;
#endif
}



void test_sraiw_u32_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,17,result,exp_result,testnumber,uint32_t,int32_t );
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint32_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,11,result,exp_result,testnumber,uint32_t,int32_t );
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint32_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,7,result,exp_result,testnumber,uint32_t,int32_t );
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint32_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,30,result,exp_result,testnumber,uint32_t,int32_t );
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint32_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,10,result,exp_result,testnumber,uint32_t,int32_t );
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint32_t);} 
	testnumber++;
#else
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,17,result,testnumber,uint32_t,int32_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,11,result,testnumber,uint32_t,int32_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,7,result,testnumber,uint32_t,int32_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,30,result,testnumber,uint32_t,int32_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,10,result,testnumber,uint32_t,int32_t);}
	testnumber++;
#endif
}



void test_sraiw_s32_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,10,result,exp_result,testnumber,int32_t,int32_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int32_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,26,result,exp_result,testnumber,int32_t,int32_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int32_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,30,result,exp_result,testnumber,int32_t,int32_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int32_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,12,result,exp_result,testnumber,int32_t,int32_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int32_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,12,result,exp_result,testnumber,int32_t,int32_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int32_t);} 
	testnumber++;
#else
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,10,result,testnumber,int32_t,int32_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,26,result,testnumber,int32_t,int32_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,30,result,testnumber,int32_t,int32_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,12,result,testnumber,int32_t,int32_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,12,result,testnumber,int32_t,int32_t);}
	testnumber++;
#endif
}



void test_sraiw_u16_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,29,result,exp_result,testnumber,uint16_t,uint16_t);
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint16_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,19,result,exp_result,testnumber,uint16_t,uint16_t);
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint16_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,15,result,exp_result,testnumber,uint16_t,uint16_t);
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint16_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,20,result,exp_result,testnumber,uint16_t,uint16_t);
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint16_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,31,result,exp_result,testnumber,uint16_t,uint16_t);
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint16_t);} 
	testnumber++;
#else
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,29,result,testnumber,uint16_t,uint16_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,19,result,testnumber,uint16_t,uint16_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,15,result,testnumber,uint16_t,uint16_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,20,result,testnumber,uint16_t,uint16_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,31,result,testnumber,uint16_t,uint16_t);}
	testnumber++;
#endif
}



void test_sraiw_s16_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,17,result,exp_result,testnumber,int16_t,int16_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int16_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,12,result,exp_result,testnumber,int16_t,int16_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int16_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,11,result,exp_result,testnumber,int16_t,int16_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int16_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,28,result,exp_result,testnumber,int16_t,int16_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int16_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,24,result,exp_result,testnumber,int16_t,int16_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int16_t);} 
	testnumber++;
#else
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,17,result,testnumber,int16_t,int16_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,12,result,testnumber,int16_t,int16_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,11,result,testnumber,int16_t,int16_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,28,result,testnumber,int16_t,int16_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,24,result,testnumber,int16_t,int16_t);}
	testnumber++;
#endif
}



void test_sraiw_u8_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,13,result,exp_result,testnumber,uint8_t,uint8_t);
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint8_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,8,result,exp_result,testnumber,uint8_t,uint8_t);
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint8_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,7,result,exp_result,testnumber,uint8_t,uint8_t);
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint8_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,8,result,exp_result,testnumber,uint8_t,uint8_t);
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint8_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,17,result,exp_result,testnumber,uint8_t,uint8_t);
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint8_t);} 
	testnumber++;
#else
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,13,result,testnumber,uint8_t,uint8_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,8,result,testnumber,uint8_t,uint8_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,7,result,testnumber,uint8_t,uint8_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,8,result,testnumber,uint8_t,uint8_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,17,result,testnumber,uint8_t,uint8_t);}
	testnumber++;
#endif
}



void test_sraiw_s8_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,9,result,exp_result,testnumber,int8_t,int8_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int8_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,22,result,exp_result,testnumber,int8_t,int8_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int8_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,6,result,exp_result,testnumber,int8_t,int8_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int8_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,31,result,exp_result,testnumber,int8_t,int8_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int8_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,11,result,exp_result,testnumber,int8_t,int8_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int8_t);} 
	testnumber++;
#else
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,9,result,testnumber,int8_t,int8_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,22,result,testnumber,int8_t,int8_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,6,result,testnumber,int8_t,int8_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,31,result,testnumber,int8_t,int8_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,11,result,testnumber,int8_t,int8_t);}
	testnumber++;
#endif
}

#endif /* UI_SRA_TEST_H */
