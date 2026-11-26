/*
**
*******************************************************************************
**
** Header file for creating I-Type and U-Type tests
**
** Usage : #include "ui_and_test.h"
*******************************************************************************
*/

#ifndef UI_AND_TEST_H
#define UI_AND_TEST_H

#ifdef SPIKE_RUN
#include "data.h"               /*!< Testbench created data */
#endif


int test_ui_and_type(int num)
{
volatile int testnumber=num; 
#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 8 bit: andi");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_ANDI_INSN_I_SPIKE8(andi, op1, -427, result, exp_result, testnumber);
	print_test_results_andi_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE8(andi, op1, 1071, result, exp_result, testnumber);
	print_test_results_andi_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE8(andi, op1, -1397, result, exp_result, testnumber);
	print_test_results_andi_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE8(andi, op1, -569, result, exp_result, testnumber);
	print_test_results_andi_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE8(andi, op1, 220, result, exp_result, testnumber);
	print_test_results_andi_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE8(andi, op1, -372, result, exp_result, testnumber);
	print_test_results_andi_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE8(andi, op1, -791, result, exp_result, testnumber);
	print_test_results_andi_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE8(andi, op1, -891, result, exp_result, testnumber);
	print_test_results_andi_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE8(andi, op1, -394, result, exp_result, testnumber);
	print_test_results_andi_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE8(andi, op1, 1059, result, exp_result, testnumber);
	print_test_results_andi_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE8(andi, op1, -747, result, exp_result, testnumber);
	print_test_results_andi_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE8(andi, op1, 948, result, exp_result, testnumber);
	print_test_results_andi_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE8(andi, op1, 1100, result, exp_result, testnumber);
	print_test_results_andi_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE8(andi, op1, -319, result, exp_result, testnumber);
	print_test_results_andi_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE8(andi, op1, -2046, result, exp_result, testnumber);
	print_test_results_andi_I8(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
#else
{	TEST_ANDI_INSN_I8(MAILBOX1, andi, op1, -427, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I8(MAILBOX1, andi, op1, 1071, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I8(MAILBOX1, andi, op1, -1397, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I8(MAILBOX1, andi, op1, -569, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I8(MAILBOX1, andi, op1, 220, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I8(MAILBOX1, andi, op1, -372, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I8(MAILBOX1, andi, op1, -791, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I8(MAILBOX1, andi, op1, -891, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I8(MAILBOX1, andi, op1, -394, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I8(MAILBOX1, andi, op1, 1059, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I8(MAILBOX1, andi, op1, -747, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I8(MAILBOX1, andi, op1, 948, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I8(MAILBOX1, andi, op1, 1100, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I8(MAILBOX1, andi, op1, -319, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I8(MAILBOX1, andi, op1, -2046, result, testnumber);}
	testnumber++;
#endif
#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 16 bit: andi");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_ANDI_INSN_I_SPIKE16(andi, op1, -472, result, exp_result, testnumber);
	print_test_results_andi_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE16(andi, op1, 67, result, exp_result, testnumber);
	print_test_results_andi_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE16(andi, op1, -1724, result, exp_result, testnumber);
	print_test_results_andi_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE16(andi, op1, 1804, result, exp_result, testnumber);
	print_test_results_andi_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE16(andi, op1, -155, result, exp_result, testnumber);
	print_test_results_andi_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE16(andi, op1, -747, result, exp_result, testnumber);
	print_test_results_andi_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE16(andi, op1, 913, result, exp_result, testnumber);
	print_test_results_andi_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE16(andi, op1, -1012, result, exp_result, testnumber);
	print_test_results_andi_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE16(andi, op1, -1070, result, exp_result, testnumber);
	print_test_results_andi_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE16(andi, op1, 336, result, exp_result, testnumber);
	print_test_results_andi_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE16(andi, op1, 1459, result, exp_result, testnumber);
	print_test_results_andi_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE16(andi, op1, -81, result, exp_result, testnumber);
	print_test_results_andi_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE16(andi, op1, 1272, result, exp_result, testnumber);
	print_test_results_andi_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE16(andi, op1, 1956, result, exp_result, testnumber);
	print_test_results_andi_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE16(andi, op1, 193, result, exp_result, testnumber);
	print_test_results_andi_I16(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
#else
{	TEST_ANDI_INSN_I16(MAILBOX1, andi, op1, -472, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I16(MAILBOX1, andi, op1, 67, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I16(MAILBOX1, andi, op1, -1724, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I16(MAILBOX1, andi, op1, 1804, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I16(MAILBOX1, andi, op1, -155, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I16(MAILBOX1, andi, op1, -747, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I16(MAILBOX1, andi, op1, 913, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I16(MAILBOX1, andi, op1, -1012, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I16(MAILBOX1, andi, op1, -1070, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I16(MAILBOX1, andi, op1, 336, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I16(MAILBOX1, andi, op1, 1459, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I16(MAILBOX1, andi, op1, -81, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I16(MAILBOX1, andi, op1, 1272, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I16(MAILBOX1, andi, op1, 1956, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I16(MAILBOX1, andi, op1, 193, result, testnumber);}
	testnumber++;
#endif
#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 32 bit: andi");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_ANDI_INSN_I_SPIKE32(andi, op1, 820, result, exp_result, testnumber);
	print_test_results_andi_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE32(andi, op1, 733, result, exp_result, testnumber);
	print_test_results_andi_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE32(andi, op1, 1991, result, exp_result, testnumber);
	print_test_results_andi_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE32(andi, op1, 1454, result, exp_result, testnumber);
	print_test_results_andi_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE32(andi, op1, -176, result, exp_result, testnumber);
	print_test_results_andi_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE32(andi, op1, 1823, result, exp_result, testnumber);
	print_test_results_andi_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE32(andi, op1, 195, result, exp_result, testnumber);
	print_test_results_andi_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE32(andi, op1, -1515, result, exp_result, testnumber);
	print_test_results_andi_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE32(andi, op1, -373, result, exp_result, testnumber);
	print_test_results_andi_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE32(andi, op1, -1966, result, exp_result, testnumber);
	print_test_results_andi_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE32(andi, op1, -1607, result, exp_result, testnumber);
	print_test_results_andi_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE32(andi, op1, -1635, result, exp_result, testnumber);
	print_test_results_andi_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE32(andi, op1, -481, result, exp_result, testnumber);
	print_test_results_andi_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE32(andi, op1, 2026, result, exp_result, testnumber);
	print_test_results_andi_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE32(andi, op1, 1406, result, exp_result, testnumber);
	print_test_results_andi_I32(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
#else
{	TEST_ANDI_INSN_I32(MAILBOX1, andi, op1, 820, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I32(MAILBOX1, andi, op1, 733, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I32(MAILBOX1, andi, op1, 1991, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I32(MAILBOX1, andi, op1, 1454, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I32(MAILBOX1, andi, op1, -176, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I32(MAILBOX1, andi, op1, 1823, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I32(MAILBOX1, andi, op1, 195, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I32(MAILBOX1, andi, op1, -1515, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I32(MAILBOX1, andi, op1, -373, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I32(MAILBOX1, andi, op1, -1966, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I32(MAILBOX1, andi, op1, -1607, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I32(MAILBOX1, andi, op1, -1635, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I32(MAILBOX1, andi, op1, -481, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I32(MAILBOX1, andi, op1, 2026, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I32(MAILBOX1, andi, op1, 1406, result, testnumber);}
	testnumber++;
#endif
#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 64 bit: andi");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, 2001, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, 1851, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, 297, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, -669, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, -1660, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, -1275, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, -682, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, 1134, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, -1404, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, -1409, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, 738, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, 1141, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, 234, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, 858, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, -69, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
#else
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, 2001, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, 1851, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, 297, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, -669, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, -1660, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, -1275, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, -682, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, 1134, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, -1404, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, -1409, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, 738, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, 1141, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, 234, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, 858, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, -69, result, testnumber);}
	testnumber++;
#endif


return testnumber;}

#endif /* UI_AND_TEST_H */
