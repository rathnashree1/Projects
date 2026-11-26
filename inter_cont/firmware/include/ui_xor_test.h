/*
**
*******************************************************************************
**
** Header file for creating I-Type and U-Type tests
**
** Usage : #include "ui_xor_test.h"
*******************************************************************************
*/

#ifndef UI_XOR_TEST_H
#define UI_XOR_TEST_H

#ifdef SPIKE_RUN
#include "data.h"               /*!< Testbench created data */
#endif


int test_ui_xor_type(int num)
{
volatile int testnumber=num; 
#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 8 bit: xori");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_XORI_INSN_I_SPIKE8(xori, op1, 1059, result, exp_result, testnumber);
	print_test_results_xori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE8(xori, op1, 1156, result, exp_result, testnumber);
	print_test_results_xori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE8(xori, op1, -1926, result, exp_result, testnumber);
	print_test_results_xori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE8(xori, op1, 1891, result, exp_result, testnumber);
	print_test_results_xori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE8(xori, op1, -1583, result, exp_result, testnumber);
	print_test_results_xori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE8(xori, op1, 535, result, exp_result, testnumber);
	print_test_results_xori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE8(xori, op1, -1781, result, exp_result, testnumber);
	print_test_results_xori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE8(xori, op1, 660, result, exp_result, testnumber);
	print_test_results_xori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE8(xori, op1, 413, result, exp_result, testnumber);
	print_test_results_xori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE8(xori, op1, 1075, result, exp_result, testnumber);
	print_test_results_xori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE8(xori, op1, -889, result, exp_result, testnumber);
	print_test_results_xori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE8(xori, op1, -1817, result, exp_result, testnumber);
	print_test_results_xori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE8(xori, op1, -463, result, exp_result, testnumber);
	print_test_results_xori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE8(xori, op1, 538, result, exp_result, testnumber);
	print_test_results_xori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE8(xori, op1, 306, result, exp_result, testnumber);
	print_test_results_xori_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
#else
{	TEST_XORI_INSN_I8(MAILBOX1, xori, op1, 1059, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I8(MAILBOX1, xori, op1, 1156, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I8(MAILBOX1, xori, op1, -1926, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I8(MAILBOX1, xori, op1, 1891, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I8(MAILBOX1, xori, op1, -1583, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I8(MAILBOX1, xori, op1, 535, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I8(MAILBOX1, xori, op1, -1781, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I8(MAILBOX1, xori, op1, 660, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I8(MAILBOX1, xori, op1, 413, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I8(MAILBOX1, xori, op1, 1075, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I8(MAILBOX1, xori, op1, -889, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I8(MAILBOX1, xori, op1, -1817, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I8(MAILBOX1, xori, op1, -463, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I8(MAILBOX1, xori, op1, 538, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I8(MAILBOX1, xori, op1, 306, result, testnumber);}
	testnumber++;
#endif
#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 16 bit: xori");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_XORI_INSN_I_SPIKE16(xori, op1, -920, result, exp_result, testnumber);
	print_test_results_xori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE16(xori, op1, -873, result, exp_result, testnumber);
	print_test_results_xori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE16(xori, op1, 987, result, exp_result, testnumber);
	print_test_results_xori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE16(xori, op1, -1752, result, exp_result, testnumber);
	print_test_results_xori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE16(xori, op1, -1393, result, exp_result, testnumber);
	print_test_results_xori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE16(xori, op1, 1369, result, exp_result, testnumber);
	print_test_results_xori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE16(xori, op1, -719, result, exp_result, testnumber);
	print_test_results_xori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE16(xori, op1, 1882, result, exp_result, testnumber);
	print_test_results_xori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE16(xori, op1, -1892, result, exp_result, testnumber);
	print_test_results_xori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE16(xori, op1, -258, result, exp_result, testnumber);
	print_test_results_xori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE16(xori, op1, -1725, result, exp_result, testnumber);
	print_test_results_xori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE16(xori, op1, 1588, result, exp_result, testnumber);
	print_test_results_xori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE16(xori, op1, 960, result, exp_result, testnumber);
	print_test_results_xori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE16(xori, op1, -116, result, exp_result, testnumber);
	print_test_results_xori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE16(xori, op1, -1887, result, exp_result, testnumber);
	print_test_results_xori_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
#else
{	TEST_XORI_INSN_I16(MAILBOX1, xori, op1, -920, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I16(MAILBOX1, xori, op1, -873, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I16(MAILBOX1, xori, op1, 987, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I16(MAILBOX1, xori, op1, -1752, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I16(MAILBOX1, xori, op1, -1393, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I16(MAILBOX1, xori, op1, 1369, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I16(MAILBOX1, xori, op1, -719, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I16(MAILBOX1, xori, op1, 1882, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I16(MAILBOX1, xori, op1, -1892, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I16(MAILBOX1, xori, op1, -258, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I16(MAILBOX1, xori, op1, -1725, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I16(MAILBOX1, xori, op1, 1588, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I16(MAILBOX1, xori, op1, 960, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I16(MAILBOX1, xori, op1, -116, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I16(MAILBOX1, xori, op1, -1887, result, testnumber);}
	testnumber++;
#endif
#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 32 bit: xori");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_XORI_INSN_I_SPIKE32(xori, op1, 170, result, exp_result, testnumber);
	print_test_results_xori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE32(xori, op1, 455, result, exp_result, testnumber);
	print_test_results_xori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE32(xori, op1, 1572, result, exp_result, testnumber);
	print_test_results_xori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE32(xori, op1, -1911, result, exp_result, testnumber);
	print_test_results_xori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE32(xori, op1, 84, result, exp_result, testnumber);
	print_test_results_xori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE32(xori, op1, 1681, result, exp_result, testnumber);
	print_test_results_xori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE32(xori, op1, 688, result, exp_result, testnumber);
	print_test_results_xori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE32(xori, op1, -884, result, exp_result, testnumber);
	print_test_results_xori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE32(xori, op1, 1112, result, exp_result, testnumber);
	print_test_results_xori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE32(xori, op1, 1363, result, exp_result, testnumber);
	print_test_results_xori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE32(xori, op1, 898, result, exp_result, testnumber);
	print_test_results_xori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE32(xori, op1, 541, result, exp_result, testnumber);
	print_test_results_xori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE32(xori, op1, -1870, result, exp_result, testnumber);
	print_test_results_xori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE32(xori, op1, -1807, result, exp_result, testnumber);
	print_test_results_xori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE32(xori, op1, -53, result, exp_result, testnumber);
	print_test_results_xori_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
#else
{	TEST_XORI_INSN_I32(MAILBOX1, xori, op1, 170, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I32(MAILBOX1, xori, op1, 455, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I32(MAILBOX1, xori, op1, 1572, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I32(MAILBOX1, xori, op1, -1911, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I32(MAILBOX1, xori, op1, 84, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I32(MAILBOX1, xori, op1, 1681, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I32(MAILBOX1, xori, op1, 688, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I32(MAILBOX1, xori, op1, -884, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I32(MAILBOX1, xori, op1, 1112, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I32(MAILBOX1, xori, op1, 1363, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I32(MAILBOX1, xori, op1, 898, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I32(MAILBOX1, xori, op1, 541, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I32(MAILBOX1, xori, op1, -1870, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I32(MAILBOX1, xori, op1, -1807, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I32(MAILBOX1, xori, op1, -53, result, testnumber);}
	testnumber++;
#endif
#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 64 bit: xori");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, 991, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, 1797, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, 1481, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, -659, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, 1574, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, -829, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, 466, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, 1392, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, -564, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, -1432, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, 1033, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, -1664, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, -759, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, -312, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, 1531, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
#else
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, 991, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, 1797, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, 1481, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, -659, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, 1574, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, -829, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, 466, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, 1392, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, -564, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, -1432, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, 1033, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, -1664, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, -759, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, -312, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, 1531, result, testnumber);}
	testnumber++;
#endif


return testnumber;}

#endif /* UI_XOR_TEST_H */
