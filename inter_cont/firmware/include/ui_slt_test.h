/*
**
*******************************************************************************
**
** Header file for creating I-Type and U-Type tests
**
** Usage : #include "ui_slt_test.h"
*******************************************************************************
*/

#ifndef UI_SLT_TEST_H
#define UI_SLT_TEST_H

#ifdef SPIKE_RUN
#include "data.h"               /*!< Testbench created data */
#endif


void test_sltiu_u8_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SLTIU_INSN_I_SPIKE(sltiu, op1, 246, result, exp_result, testnumber,uint8_t , uint8_t);
	SLTIU_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint8_t);} 
	testnumber++;
{	TEST_SLTIU_INSN_I_SPIKE(sltiu, op1, 107, result, exp_result, testnumber,uint8_t , uint8_t);
	SLTIU_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint8_t);} 
	testnumber++;
{	TEST_SLTIU_INSN_I_SPIKE(sltiu, op1, 64, result, exp_result, testnumber,uint8_t , uint8_t);
	SLTIU_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint8_t);} 
	testnumber++;
#else
{	TEST_SLTIU_INSN_I(MAILBOX1, sltiu, op1, 246, result, testnumber,uint8_t , uint8_t);}
	testnumber++;
{	TEST_SLTIU_INSN_I(MAILBOX1, sltiu, op1, 107, result, testnumber,uint8_t , uint8_t);}
	testnumber++;
{	TEST_SLTIU_INSN_I(MAILBOX1, sltiu, op1, 64, result, testnumber,uint8_t , uint8_t);}
	testnumber++;
#endif
}



void test_sltiu_u16_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SLTIU_INSN_I_SPIKE(sltiu, op1, 1016, result, exp_result, testnumber,uint16_t , uint16_t);
	SLTIU_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint16_t);} 
	testnumber++;
{	TEST_SLTIU_INSN_I_SPIKE(sltiu, op1, 1731, result, exp_result, testnumber,uint16_t , uint16_t);
	SLTIU_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint16_t);} 
	testnumber++;
{	TEST_SLTIU_INSN_I_SPIKE(sltiu, op1, 1830, result, exp_result, testnumber,uint16_t , uint16_t);
	SLTIU_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint16_t);} 
	testnumber++;
#else
{	TEST_SLTIU_INSN_I(MAILBOX1, sltiu, op1, 1016, result, testnumber,uint16_t , uint16_t);}
	testnumber++;
{	TEST_SLTIU_INSN_I(MAILBOX1, sltiu, op1, 1731, result, testnumber,uint16_t , uint16_t);}
	testnumber++;
{	TEST_SLTIU_INSN_I(MAILBOX1, sltiu, op1, 1830, result, testnumber,uint16_t , uint16_t);}
	testnumber++;
#endif
}



void test_sltiu_u32_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SLTIU_INSN_I_SPIKE(sltiu, op1, 966, result, exp_result, testnumber,uint32_t , uint32_t);
	SLTIU_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint32_t);} 
	testnumber++;
{	TEST_SLTIU_INSN_I_SPIKE(sltiu, op1, 330, result, exp_result, testnumber,uint32_t , uint32_t);
	SLTIU_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint32_t);} 
	testnumber++;
{	TEST_SLTIU_INSN_I_SPIKE(sltiu, op1, 193, result, exp_result, testnumber,uint32_t , uint32_t);
	SLTIU_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint32_t);} 
	testnumber++;
#else
{	TEST_SLTIU_INSN_I(MAILBOX1, sltiu, op1, 966, result, testnumber,uint32_t , uint32_t);}
	testnumber++;
{	TEST_SLTIU_INSN_I(MAILBOX1, sltiu, op1, 330, result, testnumber,uint32_t , uint32_t);}
	testnumber++;
{	TEST_SLTIU_INSN_I(MAILBOX1, sltiu, op1, 193, result, testnumber,uint32_t , uint32_t);}
	testnumber++;
#endif
}



void test_sltiu_u64_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SLTIU_INSN_I_SPIKE(sltiu, op1, 757, result, exp_result, testnumber,uint64_t , uint64_t);
	SLTIU_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
{	TEST_SLTIU_INSN_I_SPIKE(sltiu, op1, 1369, result, exp_result, testnumber,uint64_t , uint64_t);
	SLTIU_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
{	TEST_SLTIU_INSN_I_SPIKE(sltiu, op1, 1471, result, exp_result, testnumber,uint64_t , uint64_t);
	SLTIU_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
#else
{	TEST_SLTIU_INSN_I(MAILBOX1, sltiu, op1, 757, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
{	TEST_SLTIU_INSN_I(MAILBOX1, sltiu, op1, 1369, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
{	TEST_SLTIU_INSN_I(MAILBOX1, sltiu, op1, 1471, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
#endif
}



void test_slti_s8_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SLTI_INSN_I_SPIKE(slti, op1, -13, result, exp_result, testnumber,int8_t , int8_t);
	SLTI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,int8_t);} 
	testnumber++;
{	TEST_SLTI_INSN_I_SPIKE(slti, op1, -117, result, exp_result, testnumber,int8_t , int8_t);
	SLTI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,int8_t);} 
	testnumber++;
{	TEST_SLTI_INSN_I_SPIKE(slti, op1, 82, result, exp_result, testnumber,int8_t , int8_t);
	SLTI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,int8_t);} 
	testnumber++;
#else
{	TEST_SLTI_INSN_I(MAILBOX1, slti, op1, -13, result, testnumber,int8_t , int8_t);}
	testnumber++;
{	TEST_SLTI_INSN_I(MAILBOX1, slti, op1, -117, result, testnumber,int8_t , int8_t);}
	testnumber++;
{	TEST_SLTI_INSN_I(MAILBOX1, slti, op1, 82, result, testnumber,int8_t , int8_t);}
	testnumber++;
#endif
}



void test_slti_s16_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SLTI_INSN_I_SPIKE(slti, op1, 916, result, exp_result, testnumber,int16_t , int16_t);
	SLTI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,int16_t);} 
	testnumber++;
{	TEST_SLTI_INSN_I_SPIKE(slti, op1, 391, result, exp_result, testnumber,int16_t , int16_t);
	SLTI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,int16_t);} 
	testnumber++;
{	TEST_SLTI_INSN_I_SPIKE(slti, op1, -424, result, exp_result, testnumber,int16_t , int16_t);
	SLTI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,int16_t);} 
	testnumber++;
#else
{	TEST_SLTI_INSN_I(MAILBOX1, slti, op1, 916, result, testnumber,int16_t , int16_t);}
	testnumber++;
{	TEST_SLTI_INSN_I(MAILBOX1, slti, op1, 391, result, testnumber,int16_t , int16_t);}
	testnumber++;
{	TEST_SLTI_INSN_I(MAILBOX1, slti, op1, -424, result, testnumber,int16_t , int16_t);}
	testnumber++;
#endif
}



void test_slti_s32_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SLTI_INSN_I_SPIKE(slti, op1, -835, result, exp_result, testnumber,int32_t , int32_t);
	SLTI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,int32_t);} 
	testnumber++;
{	TEST_SLTI_INSN_I_SPIKE(slti, op1, 1591, result, exp_result, testnumber,int32_t , int32_t);
	SLTI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,int32_t);} 
	testnumber++;
{	TEST_SLTI_INSN_I_SPIKE(slti, op1, -682, result, exp_result, testnumber,int32_t , int32_t);
	SLTI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,int32_t);} 
	testnumber++;
#else
{	TEST_SLTI_INSN_I(MAILBOX1, slti, op1, -835, result, testnumber,int32_t , int32_t);}
	testnumber++;
{	TEST_SLTI_INSN_I(MAILBOX1, slti, op1, 1591, result, testnumber,int32_t , int32_t);}
	testnumber++;
{	TEST_SLTI_INSN_I(MAILBOX1, slti, op1, -682, result, testnumber,int32_t , int32_t);}
	testnumber++;
#endif
}



void test_slti_s64_ui_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_SLTI_INSN_I_SPIKE(slti, op1, 485, result, exp_result, testnumber,int64_t , int64_t);
	SLTI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,int64_t);} 
	testnumber++;
{	TEST_SLTI_INSN_I_SPIKE(slti, op1, -797, result, exp_result, testnumber,int64_t , int64_t);
	SLTI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,int64_t);} 
	testnumber++;
{	TEST_SLTI_INSN_I_SPIKE(slti, op1, -188, result, exp_result, testnumber,int64_t , int64_t);
	SLTI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,int64_t);} 
	testnumber++;
#else
{	TEST_SLTI_INSN_I(MAILBOX1, slti, op1, 485, result, testnumber,int64_t , int64_t);}
	testnumber++;
{	TEST_SLTI_INSN_I(MAILBOX1, slti, op1, -797, result, testnumber,int64_t , int64_t);}
	testnumber++;
{	TEST_SLTI_INSN_I(MAILBOX1, slti, op1, -188, result, testnumber,int64_t , int64_t);}
	testnumber++;
#endif
}

#endif /* UI_SLT_TEST_H */
