/*
**
*******************************************************************************
**
** Header file for creating I-Type and U-Type tests
**
** Usage : #include "ui_or_test.h"
*******************************************************************************
*/

#ifndef UI_OR_TEST_H
#define UI_OR_TEST_H

#ifdef SPIKE_RUN
#include "data.h"               /*!< Testbench created data */
#endif


int test_ui_or_type(int num)
{
volatile int testnumber=num; 
#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 8 bit: ori");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_ORI_INSN_I_SPIKE8(ori, op1, -420, result, exp_result, testnumber);
	print_test_results_ori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE8(ori, op1, -50, result, exp_result, testnumber);
	print_test_results_ori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE8(ori, op1, -306, result, exp_result, testnumber);
	print_test_results_ori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE8(ori, op1, 1435, result, exp_result, testnumber);
	print_test_results_ori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE8(ori, op1, -554, result, exp_result, testnumber);
	print_test_results_ori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE8(ori, op1, -1329, result, exp_result, testnumber);
	print_test_results_ori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE8(ori, op1, 1483, result, exp_result, testnumber);
	print_test_results_ori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE8(ori, op1, -2005, result, exp_result, testnumber);
	print_test_results_ori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE8(ori, op1, -908, result, exp_result, testnumber);
	print_test_results_ori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE8(ori, op1, -1724, result, exp_result, testnumber);
	print_test_results_ori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE8(ori, op1, -1382, result, exp_result, testnumber);
	print_test_results_ori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE8(ori, op1, -66, result, exp_result, testnumber);
	print_test_results_ori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE8(ori, op1, 455, result, exp_result, testnumber);
	print_test_results_ori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE8(ori, op1, -362, result, exp_result, testnumber);
	print_test_results_ori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE8(ori, op1, -310, result, exp_result, testnumber);
	print_test_results_ori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
#else
{	TEST_ORI_INSN_I8(MAILBOX1, ori, op1, -420, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I8(MAILBOX1, ori, op1, -50, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I8(MAILBOX1, ori, op1, -306, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I8(MAILBOX1, ori, op1, 1435, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I8(MAILBOX1, ori, op1, -554, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I8(MAILBOX1, ori, op1, -1329, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I8(MAILBOX1, ori, op1, 1483, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I8(MAILBOX1, ori, op1, -2005, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I8(MAILBOX1, ori, op1, -908, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I8(MAILBOX1, ori, op1, -1724, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I8(MAILBOX1, ori, op1, -1382, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I8(MAILBOX1, ori, op1, -66, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I8(MAILBOX1, ori, op1, 455, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I8(MAILBOX1, ori, op1, -362, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I8(MAILBOX1, ori, op1, -310, result, testnumber);}
	testnumber++;
#endif
#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 16 bit: ori");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_ORI_INSN_I_SPIKE16(ori, op1, -1855, result, exp_result, testnumber);
	print_test_results_ori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE16(ori, op1, -1327, result, exp_result, testnumber);
	print_test_results_ori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE16(ori, op1, 507, result, exp_result, testnumber);
	print_test_results_ori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE16(ori, op1, 1619, result, exp_result, testnumber);
	print_test_results_ori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE16(ori, op1, -1409, result, exp_result, testnumber);
	print_test_results_ori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE16(ori, op1, -442, result, exp_result, testnumber);
	print_test_results_ori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE16(ori, op1, -196, result, exp_result, testnumber);
	print_test_results_ori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE16(ori, op1, 700, result, exp_result, testnumber);
	print_test_results_ori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE16(ori, op1, -60, result, exp_result, testnumber);
	print_test_results_ori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE16(ori, op1, -23, result, exp_result, testnumber);
	print_test_results_ori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE16(ori, op1, -1880, result, exp_result, testnumber);
	print_test_results_ori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE16(ori, op1, -1363, result, exp_result, testnumber);
	print_test_results_ori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE16(ori, op1, -793, result, exp_result, testnumber);
	print_test_results_ori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE16(ori, op1, 38, result, exp_result, testnumber);
	print_test_results_ori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE16(ori, op1, -91, result, exp_result, testnumber);
	print_test_results_ori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
#else
{	TEST_ORI_INSN_I16(MAILBOX1, ori, op1, -1855, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I16(MAILBOX1, ori, op1, -1327, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I16(MAILBOX1, ori, op1, 507, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I16(MAILBOX1, ori, op1, 1619, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I16(MAILBOX1, ori, op1, -1409, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I16(MAILBOX1, ori, op1, -442, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I16(MAILBOX1, ori, op1, -196, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I16(MAILBOX1, ori, op1, 700, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I16(MAILBOX1, ori, op1, -60, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I16(MAILBOX1, ori, op1, -23, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I16(MAILBOX1, ori, op1, -1880, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I16(MAILBOX1, ori, op1, -1363, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I16(MAILBOX1, ori, op1, -793, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I16(MAILBOX1, ori, op1, 38, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I16(MAILBOX1, ori, op1, -91, result, testnumber);}
	testnumber++;
#endif
#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 32 bit: ori");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_ORI_INSN_I_SPIKE32(ori, op1, -260, result, exp_result, testnumber);
	print_test_results_ori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE32(ori, op1, 13, result, exp_result, testnumber);
	print_test_results_ori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE32(ori, op1, 622, result, exp_result, testnumber);
	print_test_results_ori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE32(ori, op1, -633, result, exp_result, testnumber);
	print_test_results_ori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE32(ori, op1, 1184, result, exp_result, testnumber);
	print_test_results_ori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE32(ori, op1, 1070, result, exp_result, testnumber);
	print_test_results_ori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE32(ori, op1, 820, result, exp_result, testnumber);
	print_test_results_ori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE32(ori, op1, 1698, result, exp_result, testnumber);
	print_test_results_ori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE32(ori, op1, -1348, result, exp_result, testnumber);
	print_test_results_ori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE32(ori, op1, 909, result, exp_result, testnumber);
	print_test_results_ori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE32(ori, op1, 1914, result, exp_result, testnumber);
	print_test_results_ori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE32(ori, op1, -247, result, exp_result, testnumber);
	print_test_results_ori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE32(ori, op1, -112, result, exp_result, testnumber);
	print_test_results_ori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE32(ori, op1, 1415, result, exp_result, testnumber);
	print_test_results_ori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE32(ori, op1, 697, result, exp_result, testnumber);
	print_test_results_ori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
#else
{	TEST_ORI_INSN_I32(MAILBOX1, ori, op1, -260, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I32(MAILBOX1, ori, op1, 13, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I32(MAILBOX1, ori, op1, 622, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I32(MAILBOX1, ori, op1, -633, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I32(MAILBOX1, ori, op1, 1184, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I32(MAILBOX1, ori, op1, 1070, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I32(MAILBOX1, ori, op1, 820, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I32(MAILBOX1, ori, op1, 1698, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I32(MAILBOX1, ori, op1, -1348, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I32(MAILBOX1, ori, op1, 909, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I32(MAILBOX1, ori, op1, 1914, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I32(MAILBOX1, ori, op1, -247, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I32(MAILBOX1, ori, op1, -112, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I32(MAILBOX1, ori, op1, 1415, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I32(MAILBOX1, ori, op1, 697, result, testnumber);}
	testnumber++;
#endif
#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 64 bit: ori");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, -553, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, -1128, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, -2023, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, -901, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, -1205, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, 1547, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, -609, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, -248, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, 903, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, 582, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, 190, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, 854, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, 629, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, 1240, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, -285, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
#else
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, -553, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, -1128, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, -2023, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, -901, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, -1205, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, 1547, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, -609, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, -248, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, 903, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, 582, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, 190, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, 854, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, 629, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, 1240, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, -285, result, testnumber);}
	testnumber++;
#endif


return testnumber;}

#endif /* UI_OR_TEST_H */
