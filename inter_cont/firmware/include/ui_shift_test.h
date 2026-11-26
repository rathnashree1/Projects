/*
**
*******************************************************************************
**
** Header file for creating I-Type and U-Type tests
**
** Usage : #include "ui_shift_test.h"
*******************************************************************************
*/

#ifndef UI_SLL_TEST_H
#define UI_SLL_TEST_H

#ifdef SPIKE_RUN
#include "data.h"               /*!< Testbench created data */
#endif


void test_slli_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SLLI_INSN_I_SPIKE(slli, op1, 2, result, exp_result, testnumber,uint64_t , uint64_t);
	SLLI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
{	TEST_SLLI_INSN_I_SPIKE(slli, op1, 56, result, exp_result, testnumber,uint64_t , uint64_t);
	SLLI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
{	TEST_SLLI_INSN_I_SPIKE(slli, op1, 32, result, exp_result, testnumber,uint64_t , uint64_t);
	SLLI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
#else
{	TEST_SLLI_INSN_I(MAILBOX1, slli, op1, 2, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
{	TEST_SLLI_INSN_I(MAILBOX1, slli, op1, 56, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
{	TEST_SLLI_INSN_I(MAILBOX1, slli, op1, 32, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
#endif
}



void test_slliw_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 24, result, exp_result, testnumber , uint32_t , uint32_t );
	SLLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint32_t);} 
	testnumber++;
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 3, result, exp_result, testnumber , uint32_t , uint32_t );
	SLLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint32_t);} 
	testnumber++;
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 11, result, exp_result, testnumber , uint32_t , uint32_t );
	SLLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint32_t);} 
	testnumber++;
#else
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 24, result, testnumber, uint32_t , uint32_t );}
	testnumber++;
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 3, result, testnumber, uint32_t , uint32_t );}
	testnumber++;
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 11, result, testnumber, uint32_t , uint32_t );}
	testnumber++;
#endif
}



void test_slliw_u8_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 31, result, exp_result, testnumber , uint8_t, uint8_t);
	SLLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint8_t);} 
	testnumber++;
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 21, result, exp_result, testnumber , uint8_t, uint8_t);
	SLLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint8_t);} 
	testnumber++;
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 21, result, exp_result, testnumber , uint8_t, uint8_t);
	SLLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint8_t);} 
	testnumber++;
#else
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 31, result, testnumber,uint8_t , uint8_t);}
	testnumber++;
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 21, result, testnumber,uint8_t , uint8_t);}
	testnumber++;
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 21, result, testnumber,uint8_t , uint8_t);}
	testnumber++;
#endif
}



void test_slliw_u16_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 4, result, exp_result, testnumber , uint16_t, uint16_t);
	SLLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint16_t);} 
	testnumber++;
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 29, result, exp_result, testnumber , uint16_t, uint16_t);
	SLLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint16_t);} 
	testnumber++;
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 3, result, exp_result, testnumber , uint16_t, uint16_t);
	SLLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint16_t);} 
	testnumber++;
#else
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 4, result, testnumber,uint16_t , uint16_t);}
	testnumber++;
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 29, result, testnumber,uint16_t , uint16_t);}
	testnumber++;
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 3, result, testnumber,uint16_t , uint16_t);}
	testnumber++;
#endif
}



void test_slliw_s8_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 15, result, exp_result, testnumber , int8_t, uint8_t);
	SLLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int8_t);} 
	testnumber++;
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 15, result, exp_result, testnumber , int8_t, uint8_t);
	SLLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int8_t);} 
	testnumber++;
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 16, result, exp_result, testnumber , int8_t, uint8_t);
	SLLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int8_t);} 
	testnumber++;
#else
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 15, result, testnumber,int8_t , uint8_t);}
	testnumber++;
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 15, result, testnumber,int8_t , uint8_t);}
	testnumber++;
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 16, result, testnumber,int8_t , uint8_t);}
	testnumber++;
#endif
}



void test_slliw_s16_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 12, result, exp_result, testnumber , int16_t, uint16_t);
	SLLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int16_t);} 
	testnumber++;
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 13, result, exp_result, testnumber , int16_t, uint16_t);
	SLLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int16_t);} 
	testnumber++;
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 24, result, exp_result, testnumber , int16_t, uint16_t);
	SLLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int16_t);} 
	testnumber++;
#else
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 12, result, testnumber,int16_t , uint16_t);}
	testnumber++;
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 13, result, testnumber,int16_t , uint16_t);}
	testnumber++;
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 24, result, testnumber,int16_t , uint16_t);}
	testnumber++;
#endif
}



void test_slliw_s32_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 13, result, exp_result, testnumber , int32_t, uint32_t);
	SLLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int32_t);} 
	testnumber++;
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 4, result, exp_result, testnumber , int32_t, uint32_t);
	SLLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int32_t);} 
	testnumber++;
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 13, result, exp_result, testnumber , int32_t, uint32_t);
	SLLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int32_t);} 
	testnumber++;
#else
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 13, result, testnumber,int32_t , uint32_t);}
	testnumber++;
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 4, result, testnumber,int32_t , uint32_t);}
	testnumber++;
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 13, result, testnumber,int32_t , uint32_t);}
	testnumber++;
#endif
}



void test_slli_s64_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SLLI_INSN_I_SPIKE(slli, op1, 8, result, exp_result, testnumber , int64_t, uint64_t);
	SLLI_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int64_t);} 
	testnumber++;
{	TEST_SLLI_INSN_I_SPIKE(slli, op1, 8, result, exp_result, testnumber , int64_t, uint64_t);
	SLLI_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int64_t);} 
	testnumber++;
{	TEST_SLLI_INSN_I_SPIKE(slli, op1, 19, result, exp_result, testnumber , int64_t, uint64_t);
	SLLI_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int64_t);} 
	testnumber++;
#else
{	TEST_SLLI_INSN_I(MAILBOX1, slli, op1, 8, result, testnumber,int64_t , uint64_t);}
	testnumber++;
{	TEST_SLLI_INSN_I(MAILBOX1, slli, op1, 8, result, testnumber,int64_t , uint64_t);}
	testnumber++;
{	TEST_SLLI_INSN_I(MAILBOX1, slli, op1, 19, result, testnumber,int64_t , uint64_t);}
	testnumber++;
#endif
}

#endif /* UI_SLL_TEST_H */
