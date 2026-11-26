/*
**
*******************************************************************************
**
** Header file for creating I-Type and U-Type tests
**
** Usage : #include "ui_srl_test.h"
*******************************************************************************
*/

#ifndef UI_SRL_TEST_H
#define UI_SRL_TEST_H

#ifdef SPIKE_RUN
#include "data.h"               /*!< Testbench created data */
#endif


void test_srli_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SRLI_INSN_I_SPIKE(srli, op1, 63, result, exp_result, testnumber,uint64_t , uint64_t);
	SRLI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
{	TEST_SRLI_INSN_I_SPIKE(srli, op1, 45, result, exp_result, testnumber,uint64_t , uint64_t);
	SRLI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
{	TEST_SRLI_INSN_I_SPIKE(srli, op1, 20, result, exp_result, testnumber,uint64_t , uint64_t);
	SRLI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
#else
{	TEST_SRLI_INSN_I(MAILBOX1, srli, op1, 63, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
{	TEST_SRLI_INSN_I(MAILBOX1, srli, op1, 45, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
{	TEST_SRLI_INSN_I(MAILBOX1, srli, op1, 20, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
#endif
}



void test_srliw_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 12, result, exp_result, testnumber , uint32_t , uint32_t );
	SRLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint32_t);} 
	testnumber++;
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 15, result, exp_result, testnumber , uint32_t , uint32_t );
	SRLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint32_t);} 
	testnumber++;
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 22, result, exp_result, testnumber , uint32_t , uint32_t );
	SRLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint32_t);} 
	testnumber++;
#else
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 12, result, testnumber, uint32_t , uint32_t );}
	testnumber++;
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 15, result, testnumber, uint32_t , uint32_t );}
	testnumber++;
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 22, result, testnumber, uint32_t , uint32_t );}
	testnumber++;
#endif
}



void test_srliw_u8_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 11, result, exp_result, testnumber , uint8_t, uint8_t);
	SRLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint8_t);} 
	testnumber++;
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 24, result, exp_result, testnumber , uint8_t, uint8_t);
	SRLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint8_t);} 
	testnumber++;
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 27, result, exp_result, testnumber , uint8_t, uint8_t);
	SRLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint8_t);} 
	testnumber++;
#else
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 11, result, testnumber,uint8_t , uint8_t);}
	testnumber++;
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 24, result, testnumber,uint8_t , uint8_t);}
	testnumber++;
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 27, result, testnumber,uint8_t , uint8_t);}
	testnumber++;
#endif
}



void test_srliw_u16_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 19, result, exp_result, testnumber , uint16_t, uint16_t);
	SRLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint16_t);} 
	testnumber++;
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 1, result, exp_result, testnumber , uint16_t, uint16_t);
	SRLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint16_t);} 
	testnumber++;
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 4, result, exp_result, testnumber , uint16_t, uint16_t);
	SRLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint16_t);} 
	testnumber++;
#else
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 19, result, testnumber,uint16_t , uint16_t);}
	testnumber++;
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 1, result, testnumber,uint16_t , uint16_t);}
	testnumber++;
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 4, result, testnumber,uint16_t , uint16_t);}
	testnumber++;
#endif
}



void test_srliw_s8_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 13, result, exp_result, testnumber , int8_t, uint8_t);
	SRLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int8_t);} 
	testnumber++;
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 10, result, exp_result, testnumber , int8_t, uint8_t);
	SRLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int8_t);} 
	testnumber++;
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 2, result, exp_result, testnumber , int8_t, uint8_t);
	SRLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int8_t);} 
	testnumber++;
#else
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 13, result, testnumber,int8_t , uint8_t);}
	testnumber++;
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 10, result, testnumber,int8_t , uint8_t);}
	testnumber++;
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 2, result, testnumber,int8_t , uint8_t);}
	testnumber++;
#endif
}



void test_srliw_s16_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 31, result, exp_result, testnumber , int16_t, uint16_t);
	SRLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int16_t);} 
	testnumber++;
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 18, result, exp_result, testnumber , int16_t, uint16_t);
	SRLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int16_t);} 
	testnumber++;
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 25, result, exp_result, testnumber , int16_t, uint16_t);
	SRLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int16_t);} 
	testnumber++;
#else
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 31, result, testnumber,int16_t , uint16_t);}
	testnumber++;
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 18, result, testnumber,int16_t , uint16_t);}
	testnumber++;
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 25, result, testnumber,int16_t , uint16_t);}
	testnumber++;
#endif
}



void test_srliw_s32_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 24, result, exp_result, testnumber , int32_t, uint32_t);
	SRLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int32_t);} 
	testnumber++;
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 9, result, exp_result, testnumber , int32_t, uint32_t);
	SRLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int32_t);} 
	testnumber++;
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 25, result, exp_result, testnumber , int32_t, uint32_t);
	SRLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int32_t);} 
	testnumber++;
#else
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 24, result, testnumber,int32_t , uint32_t);}
	testnumber++;
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 9, result, testnumber,int32_t , uint32_t);}
	testnumber++;
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 25, result, testnumber,int32_t , uint32_t);}
	testnumber++;
#endif
}



void test_srli_s64_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SRLI_INSN_I_SPIKE(srli, op1, 29, result, exp_result, testnumber , int64_t, uint64_t);
	SRLI_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int64_t);} 
	testnumber++;
{	TEST_SRLI_INSN_I_SPIKE(srli, op1, 4, result, exp_result, testnumber , int64_t, uint64_t);
	SRLI_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int64_t);} 
	testnumber++;
{	TEST_SRLI_INSN_I_SPIKE(srli, op1, 5, result, exp_result, testnumber , int64_t, uint64_t);
	SRLI_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int64_t);} 
	testnumber++;
#else
{	TEST_SRLI_INSN_I(MAILBOX1, srli, op1, 29, result, testnumber,int64_t , uint64_t);}
	testnumber++;
{	TEST_SRLI_INSN_I(MAILBOX1, srli, op1, 4, result, testnumber,int64_t , uint64_t);}
	testnumber++;
{	TEST_SRLI_INSN_I(MAILBOX1, srli, op1, 5, result, testnumber,int64_t , uint64_t);}
	testnumber++;
#endif
}

#endif /* UI_SRL_TEST_H */
