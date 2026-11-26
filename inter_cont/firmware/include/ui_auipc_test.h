/*
**
*******************************************************************************
**
** Header file for creating I-Type and U-Type tests
**
** Usage : #include "ui_auipc_test.h"
*******************************************************************************
*/

#ifndef UI_AUIPC_TEST_H
#define UI_AUIPC_TEST_H

#ifdef SPIKE_RUN
#include "data.h"               /*!< Testbench created data */
#endif


void test_auipc_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_AUIPC_INSN_I_SPIKE(auipc , op1 , 699110, result, exp_result, testnumber , uint32_t ,int64_t);
	PRINT_AUIPC_TEST_RESULT_I(testnumber, 699110 , result, exp_result);} 
	testnumber++;
{	TEST_AUIPC_INSN_I_SPIKE(auipc , op1 , 835753, result, exp_result, testnumber , uint32_t ,int64_t);
	PRINT_AUIPC_TEST_RESULT_I(testnumber, 835753 , result, exp_result);} 
	testnumber++;
{	TEST_AUIPC_INSN_I_SPIKE(auipc , op1 , 607493, result, exp_result, testnumber , uint32_t ,int64_t);
	PRINT_AUIPC_TEST_RESULT_I(testnumber, 607493 , result, exp_result);} 
	testnumber++;
#else
{	TEST_AUIPC_INSN_I( auipc , 699110, result, testnumber ,uint32_t , int64_t );}
	testnumber++;
{	TEST_AUIPC_INSN_I( auipc , 835753, result, testnumber ,uint32_t , int64_t );}
	testnumber++;
{	TEST_AUIPC_INSN_I( auipc , 607493, result, testnumber ,uint32_t , int64_t );}
	testnumber++;
#endif
}

void test_auipc_jalr_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_AUIPC_INSN_I_SPIKE(auipc , op1 , 769480, result, exp_result, testnumber , uint32_t ,int64_t);
	PRINT_AUIPC_TEST_RESULT_I(testnumber, 769480 , result, exp_result);} 
	testnumber++;
{	TEST_AUIPC_INSN_I_SPIKE(auipc , op1 , 922672, result, exp_result, testnumber , uint32_t ,int64_t);
	PRINT_AUIPC_TEST_RESULT_I(testnumber, 922672 , result, exp_result);} 
	testnumber++;
{	TEST_AUIPC_INSN_I_SPIKE(auipc , op1 , 5804, result, exp_result, testnumber , uint32_t ,int64_t);
	PRINT_AUIPC_TEST_RESULT_I(testnumber, 5804 , result, exp_result);} 
	testnumber++;
#else
{	TEST_AUIPC_JALR_INSN_I( auipc , jalr, 769480, 1584, result, testnumber ,uint32_t , int64_t );}
	testnumber++;
{	TEST_AUIPC_JALR_INSN_I( auipc , jalr, 922672, 260, result, testnumber ,uint32_t , int64_t );}
	testnumber++;
{	TEST_AUIPC_JALR_INSN_I( auipc , jalr, 5804, 1480, result, testnumber ,uint32_t , int64_t );}
	testnumber++;
#endif
}

void test_jalr_auipc_type(int k)
{
volatile int testnumber=k; 
#ifdef SPIKE_RUN
{	TEST_AUIPC_INSN_I_SPIKE(auipc , op1 , 286964, result, exp_result, testnumber , uint32_t ,int64_t);
	PRINT_AUIPC_TEST_RESULT_I(testnumber, 286964 , result, exp_result);} 
	testnumber++;
#else
{	TEST_JALR_AUIPC_INSN_I( jalr , auipc, 596, 286964 , result, testnumber ,uint32_t , int64_t );}
	testnumber++;
#endif
}

#endif /* UI_AUIPC_TEST_H */
