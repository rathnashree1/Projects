/*
**
*******************************************************************************
**
** Header file for creating I-Type and U-Type tests
**
** Usage : #include "ui_load_store_1_test.h"
*******************************************************************************
*/

#ifndef UI_LOAD_STORE_1_TEST_H
#define UI_LOAD_STORE_1_TEST_H

#ifdef SPIKE_RUN
#include "data.h"               /*!< Testbench created data */
#endif


void test_sb_lb_type(int k)
{
uint64_t base_addrs = START_ADDRS + 0x800;
  int64_t *addrs_pt = base_addrs ;
volatile int testnumber=k; 
#ifdef SPIKE_RUN
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 885, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -1273, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -715, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -863, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 557, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -191, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 1522, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -2024, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 3, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -713, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 1313, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 540, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -1740, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 1532, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -542, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 303, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 455, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 1889, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 1357, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -1165, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -1524, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -1277, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -1893, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -441, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -758, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 53, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 1753, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -1693, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -1173, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -1792, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -592, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -550, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -417, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -375, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -181, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 1995, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 986, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 1722, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -1174, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -1704, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 1560, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -1287, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -207, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 1302, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -298, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 781, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -254, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -1585, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 423, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -914, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -1490, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 1492, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -44, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 1701, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 190, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 971, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -1661, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -685, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 1832, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -177, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 1891, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 893, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
#else
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 885, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -1273, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -715, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -863, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 557, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -191, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 1522, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -2024, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 3, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -713, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 1313, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 540, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -1740, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 1532, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -542, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 303, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 455, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 1889, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 1357, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -1165, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -1524, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -1277, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -1893, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -441, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -758, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 53, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 1753, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -1693, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -1173, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -1792, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -592, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -550, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -417, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -375, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -181, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 1995, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 986, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 1722, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -1174, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -1704, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 1560, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -1287, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -207, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 1302, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -298, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 781, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -254, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -1585, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 423, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -914, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -1490, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 1492, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -44, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 1701, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 190, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 971, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -1661, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -685, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 1832, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -177, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 1891, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 893, result, testnumber ,int8_t , int8_t );}
	testnumber++;
#endif
}

void test_sb_lbu_type(int k)
{
uint64_t base_addrs = START_ADDRS + 0x800;
  int64_t *addrs_pt = base_addrs ;
volatile int testnumber=k; 
#ifdef SPIKE_RUN
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -1062, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 1170, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 516, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -1906, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -578, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -570, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -1612, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 66, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 415, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 190, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 136, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 468, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 773, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 348, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -747, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 1974, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 598, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 1970, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 1692, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 994, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 555, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 1257, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 814, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 1114, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 1621, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -1509, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 1018, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -1650, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -323, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 1219, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -75, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -639, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 2001, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 60, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -334, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -1379, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -1764, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 280, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 278, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 448, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -1996, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 53, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 752, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 440, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -1788, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -1271, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -1153, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -641, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -1941, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -1516, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -2019, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -1439, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 841, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 1577, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -752, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -571, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -432, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -781, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -704, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 1898, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 1764, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , -1942, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
#else
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -1062, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 1170, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 516, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -1906, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -578, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -570, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -1612, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 66, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 415, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 190, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 136, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 468, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 773, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 348, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -747, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 1974, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 598, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 1970, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 1692, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 994, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 555, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 1257, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 814, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 1114, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 1621, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -1509, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 1018, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -1650, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -323, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 1219, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -75, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -639, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 2001, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 60, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -334, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -1379, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -1764, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 280, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 278, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 448, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -1996, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 53, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 752, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 440, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -1788, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -1271, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -1153, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -641, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -1941, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -1516, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -2019, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -1439, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 841, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 1577, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -752, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -571, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -432, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -781, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -704, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 1898, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 1764, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , -1942, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
#endif
}

void test_sh_lh_type(int k)
{
uint64_t base_addrs = START_ADDRS + 0x800;
  int64_t *addrs_pt = base_addrs ;
volatile int testnumber=k; 
#ifdef SPIKE_RUN
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -596, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -548, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 1284, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 1690, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 1352, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 596, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1426, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 202, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 1304, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 238, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1952, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -412, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -794, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1132, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -692, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 1268, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -56, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 420, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1276, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 1690, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 154, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1408, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 160, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 1448, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1654, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -438, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -820, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 1398, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 116, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 1770, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 1938, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1046, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 896, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 1974, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1848, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1894, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 876, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1964, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1194, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -424, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1726, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1774, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1616, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 328, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 108, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 1514, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 798, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1016, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1478, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1794, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 1462, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -56, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -128, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 1272, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 1500, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -404, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -210, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1864, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 516, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 80, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1604, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 168, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
#else
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -596, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -548, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 1284, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 1690, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 1352, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 596, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1426, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 202, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 1304, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 238, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1952, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -412, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -794, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1132, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -692, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 1268, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -56, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 420, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1276, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 1690, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 154, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1408, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 160, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 1448, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1654, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -438, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -820, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 1398, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 116, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 1770, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 1938, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1046, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 896, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 1974, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1848, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1894, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 876, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1964, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1194, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -424, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1726, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1774, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1616, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 328, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 108, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 1514, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 798, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1016, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1478, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1794, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 1462, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -56, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -128, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 1272, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 1500, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -404, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -210, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1864, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 516, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 80, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1604, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 168, result, testnumber ,int16_t , int16_t );}
	testnumber++;
#endif
}

void test_sh_lhu_type(int k)
{
uint64_t base_addrs = START_ADDRS + 0x800;
  int64_t *addrs_pt = base_addrs ;
volatile int testnumber=k; 
#ifdef SPIKE_RUN
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 640, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 1090, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 1584, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -2018, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -1244, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 1502, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -1718, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -1528, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -968, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -86, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 624, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 812, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -1456, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -154, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 840, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -710, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 698, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -322, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 1688, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 1720, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 1654, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 2040, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -2028, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 912, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -300, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 1548, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -1496, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 720, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 420, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -1590, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 924, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 1880, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 1502, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 978, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -1926, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -1862, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 302, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 1964, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -204, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 1840, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 188, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -1162, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -620, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -1276, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -988, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 220, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 764, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -2048, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 1574, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -1826, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -1408, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -1150, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -1918, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -320, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 262, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -1640, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -514, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 1432, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -1478, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 1750, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -36, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -310, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
#else
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 640, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 1090, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 1584, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -2018, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -1244, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 1502, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -1718, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -1528, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -968, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -86, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 624, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 812, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -1456, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -154, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 840, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -710, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 698, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -322, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 1688, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 1720, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 1654, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 2040, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -2028, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 912, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -300, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 1548, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -1496, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 720, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 420, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -1590, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 924, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 1880, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 1502, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 978, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -1926, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -1862, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 302, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 1964, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -204, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 1840, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 188, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -1162, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -620, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -1276, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -988, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 220, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 764, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -2048, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 1574, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -1826, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -1408, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -1150, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -1918, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -320, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 262, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -1640, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -514, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 1432, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -1478, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 1750, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -36, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -310, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
#endif
}

void test_sw_lw_type(int k)
{
uint64_t base_addrs = START_ADDRS + 0x800;
  int64_t *addrs_pt = base_addrs ;
volatile int testnumber=k; 
#ifdef SPIKE_RUN
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1380, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1380, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 1684, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 1016, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 1940, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 336, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 1148, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 1912, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -524, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1500, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 468, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 1072, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1588, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -204, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 520, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1304, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1792, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1848, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 840, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 1900, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 1064, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -644, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1752, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 1100, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1724, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -928, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1368, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 188, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 100, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 256, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1932, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 460, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -768, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -948, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1600, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 1012, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1848, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -724, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1304, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 856, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 392, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1692, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 1536, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -764, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 56, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 596, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 64, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1908, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1816, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 1160, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1152, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1748, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1672, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -160, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 1628, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 1072, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -788, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1140, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 108, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -948, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , -1364, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 1204, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
#else
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1380, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1380, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 1684, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 1016, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 1940, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 336, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 1148, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 1912, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -524, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1500, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 468, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 1072, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1588, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -204, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 520, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1304, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1792, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1848, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 840, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 1900, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 1064, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -644, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1752, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 1100, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1724, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -928, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1368, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 188, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 100, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 256, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1932, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 460, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -768, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -948, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1600, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 1012, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1848, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -724, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1304, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 856, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 392, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1692, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 1536, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -764, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 56, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 596, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 64, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1908, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1816, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 1160, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1152, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1748, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1672, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -160, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 1628, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 1072, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -788, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1140, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 108, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -948, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , -1364, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 1204, result, testnumber ,int32_t , int32_t );}
	testnumber++;
#endif
}

void test_sw_lwu_type(int k)
{
uint64_t base_addrs = START_ADDRS + 0x800;
  int64_t *addrs_pt = base_addrs ;
volatile int testnumber=k; 
#ifdef SPIKE_RUN
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -620, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -228, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 496, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1820, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 992, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1852, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1836, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1224, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1420, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -556, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 136, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -460, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -564, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -1192, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -912, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -996, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1884, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -876, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 872, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1564, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -436, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -880, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 576, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 176, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -52, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -648, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1260, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -1540, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -420, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1708, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1344, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 112, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1064, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -940, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -328, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -1448, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -1672, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -1092, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -668, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -1716, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -1720, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 732, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -1136, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -1824, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -800, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1916, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1796, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -312, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -44, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1048, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1160, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -1408, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1056, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -1672, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -352, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 280, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1052, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -464, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1044, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -1084, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -144, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 16, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
#else
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -620, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -228, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 496, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1820, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 992, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1852, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1836, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1224, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1420, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -556, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 136, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -460, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -564, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -1192, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -912, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -996, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1884, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -876, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 872, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1564, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -436, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -880, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 576, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 176, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -52, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -648, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1260, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -1540, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -420, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1708, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1344, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 112, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1064, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -940, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -328, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -1448, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -1672, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -1092, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -668, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -1716, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -1720, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 732, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -1136, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -1824, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -800, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1916, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1796, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -312, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -44, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1048, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1160, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -1408, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1056, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -1672, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -352, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 280, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1052, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -464, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1044, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -1084, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -144, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 16, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
#endif
}

void test_sd_ld_type(int k)
{
uint64_t base_addrs = START_ADDRS + 0x800;
  int64_t *addrs_pt = base_addrs ;
volatile int testnumber=k; 
#ifdef SPIKE_RUN
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -536, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -952, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 1560, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -1624, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 448, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 72, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -1248, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -704, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -1856, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 1968, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -1192, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -936, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -624, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -2048, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 1728, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -192, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -1200, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 1144, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 240, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 568, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -1792, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -1624, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 232, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 24, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 712, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -856, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -1784, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 1120, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -352, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -992, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 1464, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 1984, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -1432, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -1384, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -856, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 1400, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 976, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 736, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -1608, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 0, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 1336, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -1496, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 1848, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -1560, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -368, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 1384, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 960, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 336, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 608, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -1656, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -1408, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 1848, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -704, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 104, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 1088, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -1824, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -584, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -648, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -856, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 296, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -888, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -904, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
#else
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -536, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -952, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 1560, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -1624, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 448, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 72, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -1248, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -704, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -1856, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 1968, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -1192, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -936, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -624, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -2048, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 1728, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -192, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -1200, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 1144, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 240, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 568, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -1792, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -1624, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 232, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 24, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 712, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -856, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -1784, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 1120, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -352, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -992, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 1464, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 1984, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -1432, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -1384, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -856, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 1400, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 976, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 736, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -1608, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 0, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 1336, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -1496, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 1848, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -1560, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -368, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 1384, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 960, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 336, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 608, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -1656, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -1408, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 1848, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -704, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 104, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 1088, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -1824, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -584, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -648, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -856, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 296, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -888, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -904, result, testnumber ,int64_t , int64_t );}
	testnumber++;
#endif
}

#endif /* UI_LOAD_STORE_1_TEST_H */
