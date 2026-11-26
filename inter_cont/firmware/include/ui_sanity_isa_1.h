/*
**
*******************************************************************************
**
** Header file for creating I-Type and U-Type tests
**
** Usage : #include "ui_sanity_isa_1.h"
*******************************************************************************
*/

#ifndef UI_TEST_SANITY_ISA_1_H
#define UI_TEST_SANITY_ISA_1_H

#ifdef SPIKE_RUN
#include "data.h"               /*!< Testbench created data */
#endif
#define TEST_COUNT     (5) /*!< Test count             */


int test_ui_sanity_isa_1_type(int num)
{
volatile int testnumber=num; 
#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 64 bit: addi");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_ADDI_INSN_I_SPIKE(addi, op1, -941, result, exp_result, testnumber);
	print_test_results_I(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ADDI_INSN_I_SPIKE(addi, op1, 1823, result, exp_result, testnumber);
	print_test_results_I(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ADDI_INSN_I_SPIKE(addi, op1, 619, result, exp_result, testnumber);
	print_test_results_I(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
#else
{	TEST_ADDI_INSN_I(MAILBOX1, addi, op1, -941, result, testnumber);}
	testnumber++;
{	TEST_ADDI_INSN_I(MAILBOX1, addi, op1, 1823, result, testnumber);}
	testnumber++;
{	TEST_ADDI_INSN_I(MAILBOX1, addi, op1, 619, result, testnumber);}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 32 bit: addiw");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_ADDIW_INSN_I_SPIKE(addi, op1, 790, result, exp_result, testnumber);
	print_test_results_I(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ADDIW_INSN_I_SPIKE(addi, op1, 1224, result, exp_result, testnumber);
	print_test_results_I(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ADDIW_INSN_I_SPIKE(addi, op1, -1413, result, exp_result, testnumber);
	print_test_results_I(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
#else
{	TEST_ADDIW_INSN_I(MAILBOX1, addi, op1, 790, result, testnumber);}
	testnumber++;
{	TEST_ADDIW_INSN_I(MAILBOX1, addi, op1, 1224, result, testnumber);}
	testnumber++;
{	TEST_ADDIW_INSN_I(MAILBOX1, addi, op1, -1413, result, testnumber);}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 64bit : andi");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, -1604, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, -1271, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ANDI_INSN_I_SPIKE64(andi, op1, -1220, result, exp_result, testnumber);
	print_test_results_andi_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
#else
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, -1604, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, -1271, result, testnumber);}
	testnumber++;
{	TEST_ANDI_INSN_I64(MAILBOX1, andi, op1, -1220, result, testnumber);}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 64bit : ori");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, 1433, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, -606, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_ORI_INSN_I_SPIKE64(ori, op1, -1963, result, exp_result, testnumber);
	print_test_results_ori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
#else
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, 1433, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, -606, result, testnumber);}
	testnumber++;
{	TEST_ORI_INSN_I64(MAILBOX1, ori, op1, -1963, result, testnumber);}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 64bit : xori");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, 2037, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, -708, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
{	TEST_XORI_INSN_I_SPIKE64(xori, op1, -1743, result, exp_result, testnumber);
	print_test_results_xori_I64(testnumber, op1, op2, result, exp_result);} 
	testnumber++;
#else
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, 2037, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, -708, result, testnumber);}
	testnumber++;
{	TEST_XORI_INSN_I64(MAILBOX1, xori, op1, -1743, result, testnumber);}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 64 bit unsigned: slli");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_SLLI_INSN_I_SPIKE(slli, op1, 1, result, exp_result, testnumber,uint64_t , uint64_t);
	SLLI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
{	TEST_SLLI_INSN_I_SPIKE(slli, op1, 18, result, exp_result, testnumber,uint64_t , uint64_t);
	SLLI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
{	TEST_SLLI_INSN_I_SPIKE(slli, op1, 25, result, exp_result, testnumber,uint64_t , uint64_t);
	SLLI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
#else
{	TEST_SLLI_INSN_I(MAILBOX1, slli, op1, 1, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
{	TEST_SLLI_INSN_I(MAILBOX1, slli, op1, 18, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
{	TEST_SLLI_INSN_I(MAILBOX1, slli, op1, 25, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 64 bit signed: slli");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_SLLI_INSN_I_SPIKE(slli, op1, 0, result, exp_result, testnumber , int64_t, uint64_t);
	SLLI_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int64_t);} 
	testnumber++;
{	TEST_SLLI_INSN_I_SPIKE(slli, op1, 18, result, exp_result, testnumber , int64_t, uint64_t);
	SLLI_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int64_t);} 
	testnumber++;
{	TEST_SLLI_INSN_I_SPIKE(slli, op1, 25, result, exp_result, testnumber , int64_t, uint64_t);
	SLLI_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int64_t);} 
	testnumber++;
#else
{	TEST_SLLI_INSN_I(MAILBOX1, slli, op1, 0, result, testnumber,int64_t , uint64_t);}
	testnumber++;
{	TEST_SLLI_INSN_I(MAILBOX1, slli, op1, 18, result, testnumber,int64_t , uint64_t);}
	testnumber++;
{	TEST_SLLI_INSN_I(MAILBOX1, slli, op1, 25, result, testnumber,int64_t , uint64_t);}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 32bit unsigned: slliw");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 16, result, exp_result, testnumber , uint32_t , uint32_t );
	SLLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint32_t);} 
	testnumber++;
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 5, result, exp_result, testnumber , uint32_t , uint32_t );
	SLLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint32_t);} 
	testnumber++;
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 6, result, exp_result, testnumber , uint32_t , uint32_t );
	SLLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint32_t);} 
	testnumber++;
#else
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 16, result, testnumber, uint32_t , uint32_t );}
	testnumber++;
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 5, result, testnumber, uint32_t , uint32_t );}
	testnumber++;
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 6, result, testnumber, uint32_t , uint32_t );}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 32bit signed: slliw");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 7, result, exp_result, testnumber , int32_t, uint32_t);
	SLLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int32_t);} 
	testnumber++;
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 26, result, exp_result, testnumber , int32_t, uint32_t);
	SLLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int32_t);} 
	testnumber++;
{	TEST_SLLIW_INSN_I_SPIKE(slliw, op1, 24, result, exp_result, testnumber , int32_t, uint32_t);
	SLLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int32_t);} 
	testnumber++;
#else
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 7, result, testnumber,int32_t , uint32_t);}
	testnumber++;
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 26, result, testnumber,int32_t , uint32_t);}
	testnumber++;
{	TEST_SLLIW_INSN_I(MAILBOX1, slliw, op1, 24, result, testnumber,int32_t , uint32_t);}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 64bit unsigned: srli");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_SRLI_INSN_I_SPIKE(srli, op1, 42, result, exp_result, testnumber,uint64_t , uint64_t);
	SRLI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
{	TEST_SRLI_INSN_I_SPIKE(srli, op1, 23, result, exp_result, testnumber,uint64_t , uint64_t);
	SRLI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
{	TEST_SRLI_INSN_I_SPIKE(srli, op1, 10, result, exp_result, testnumber,uint64_t , uint64_t);
	SRLI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
#else
{	TEST_SRLI_INSN_I(MAILBOX1, srli, op1, 42, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
{	TEST_SRLI_INSN_I(MAILBOX1, srli, op1, 23, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
{	TEST_SRLI_INSN_I(MAILBOX1, srli, op1, 10, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 64bit signed: srli");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_SRLI_INSN_I_SPIKE(srli, op1, 8, result, exp_result, testnumber , int64_t, uint64_t);
	SRLI_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int64_t);} 
	testnumber++;
{	TEST_SRLI_INSN_I_SPIKE(srli, op1, 8, result, exp_result, testnumber , int64_t, uint64_t);
	SRLI_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int64_t);} 
	testnumber++;
{	TEST_SRLI_INSN_I_SPIKE(srli, op1, 11, result, exp_result, testnumber , int64_t, uint64_t);
	SRLI_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int64_t);} 
	testnumber++;
#else
{	TEST_SRLI_INSN_I(MAILBOX1, srli, op1, 8, result, testnumber,int64_t , uint64_t);}
	testnumber++;
{	TEST_SRLI_INSN_I(MAILBOX1, srli, op1, 8, result, testnumber,int64_t , uint64_t);}
	testnumber++;
{	TEST_SRLI_INSN_I(MAILBOX1, srli, op1, 11, result, testnumber,int64_t , uint64_t);}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 32bit unsigned: srliw");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 30, result, exp_result, testnumber , uint32_t , uint32_t );
	SRLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint32_t);} 
	testnumber++;
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 23, result, exp_result, testnumber , uint32_t , uint32_t );
	SRLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint32_t);} 
	testnumber++;
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 9, result, exp_result, testnumber , uint32_t , uint32_t );
	SRLIW_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result , uint32_t);} 
	testnumber++;
#else
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 30, result, testnumber, uint32_t , uint32_t );}
	testnumber++;
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 23, result, testnumber, uint32_t , uint32_t );}
	testnumber++;
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 9, result, testnumber, uint32_t , uint32_t );}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 32bit signed: srliw");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 5, result, exp_result, testnumber , int32_t, uint32_t);
	SRLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int32_t);} 
	testnumber++;
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 13, result, exp_result, testnumber , int32_t, uint32_t);
	SRLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int32_t);} 
	testnumber++;
{	TEST_SRLIW_INSN_I_SPIKE(srliw, op1, 12, result, exp_result, testnumber , int32_t, uint32_t);
	SRLIW_PRINT_TEST_RESULTS_S(testnumber, op1, op2, result, exp_result , int32_t);} 
	testnumber++;
#else
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 5, result, testnumber,int32_t , uint32_t);}
	testnumber++;
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 13, result, testnumber,int32_t , uint32_t);}
	testnumber++;
{	TEST_SRLIW_INSN_I(MAILBOX1, srliw, op1, 12, result, testnumber,int32_t , uint32_t);}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 64bit unsigned: sltiu");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_SLTIU_INSN_I_SPIKE(sltiu, op1, 1773, result, exp_result, testnumber,uint64_t , uint64_t);
	SLTIU_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
{	TEST_SLTIU_INSN_I_SPIKE(sltiu, op1, 1828, result, exp_result, testnumber,uint64_t , uint64_t);
	SLTIU_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
{	TEST_SLTIU_INSN_I_SPIKE(sltiu, op1, 1520, result, exp_result, testnumber,uint64_t , uint64_t);
	SLTIU_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,uint64_t);} 
	testnumber++;
#else
{	TEST_SLTIU_INSN_I(MAILBOX1, sltiu, op1, 1773, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
{	TEST_SLTIU_INSN_I(MAILBOX1, sltiu, op1, 1828, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
{	TEST_SLTIU_INSN_I(MAILBOX1, sltiu, op1, 1520, result, testnumber,uint64_t , uint64_t);}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 64bit signed: slti");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_SLTI_INSN_I_SPIKE(slti, op1, 1807, result, exp_result, testnumber,int64_t , int64_t);
	SLTI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,int64_t);} 
	testnumber++;
{	TEST_SLTI_INSN_I_SPIKE(slti, op1, 1887, result, exp_result, testnumber,int64_t , int64_t);
	SLTI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,int64_t);} 
	testnumber++;
{	TEST_SLTI_INSN_I_SPIKE(slti, op1, -652, result, exp_result, testnumber,int64_t , int64_t);
	SLTI_PRINT_TEST_RESULTS(testnumber, op1, op2, result, exp_result,int64_t);} 
	testnumber++;
#else
{	TEST_SLTI_INSN_I(MAILBOX1, slti, op1, 1807, result, testnumber,int64_t , int64_t);}
	testnumber++;
{	TEST_SLTI_INSN_I(MAILBOX1, slti, op1, 1887, result, testnumber,int64_t , int64_t);}
	testnumber++;
{	TEST_SLTI_INSN_I(MAILBOX1, slti, op1, -652, result, testnumber,int64_t , int64_t);}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 64bit unsigned: srai");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_SRAI_INSN_I_SPIKE(srai,op1,51,result,exp_result,testnumber,int64_t,int64_t);
	SRAI_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int64_t);} 
	testnumber++;
{	TEST_SRAI_INSN_I_SPIKE(srai,op1,40,result,exp_result,testnumber,int64_t,int64_t);
	SRAI_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int64_t);} 
	testnumber++;
{	TEST_SRAI_INSN_I_SPIKE(srai,op1,18,result,exp_result,testnumber,int64_t,int64_t);
	SRAI_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int64_t);} 
	testnumber++;
#else
{	TEST_SRAI_INSN_I(MAILBOX1,srai,op1,51,result,testnumber,int64_t,int64_t);}
	testnumber++;
{	TEST_SRAI_INSN_I(MAILBOX1,srai,op1,40,result,testnumber,int64_t,int64_t);}
	testnumber++;
{	TEST_SRAI_INSN_I(MAILBOX1,srai,op1,18,result,testnumber,int64_t,int64_t);}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 64bit signed: srai");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_SRAI_INSN_I_SPIKE(srai,op1,28,result,exp_result,testnumber,int64_t,int64_t);
	SRAI_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int64_t);} 
	testnumber++;
{	TEST_SRAI_INSN_I_SPIKE(srai,op1,33,result,exp_result,testnumber,int64_t,int64_t);
	SRAI_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int64_t);} 
	testnumber++;
{	TEST_SRAI_INSN_I_SPIKE(srai,op1,32,result,exp_result,testnumber,int64_t,int64_t);
	SRAI_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int64_t);} 
	testnumber++;
#else
{	TEST_SRAI_INSN_I(MAILBOX1,srai,op1,28,result,testnumber,int64_t,int64_t);}
	testnumber++;
{	TEST_SRAI_INSN_I(MAILBOX1,srai,op1,33,result,testnumber,int64_t,int64_t);}
	testnumber++;
{	TEST_SRAI_INSN_I(MAILBOX1,srai,op1,32,result,testnumber,int64_t,int64_t);}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 32bit unsigned: sraiw");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,12,result,exp_result,testnumber,uint32_t,int32_t );
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint32_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,6,result,exp_result,testnumber,uint32_t,int32_t );
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint32_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,24,result,exp_result,testnumber,uint32_t,int32_t );
	SRAIW_PRINT_RESULT_U(testnumber,op1,op2,result,exp_result,uint32_t);} 
	testnumber++;
#else
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,12,result,testnumber,uint32_t,int32_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,6,result,testnumber,uint32_t,int32_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,24,result,testnumber,uint32_t,int32_t);}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 32bit signed: sraiw");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,10,result,exp_result,testnumber,int32_t,int32_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int32_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,19,result,exp_result,testnumber,int32_t,int32_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int32_t);} 
	testnumber++;
{	TEST_SRAIW_INSN_I_SPIKE(sraiw,op1,10,result,exp_result,testnumber,int32_t,int32_t);
	SRAIW_PRINT_RESULT_S(testnumber,op1,op2,result,exp_result,int32_t);} 
	testnumber++;
#else
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,10,result,testnumber,int32_t,int32_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,19,result,testnumber,int32_t,int32_t);}
	testnumber++;
{	TEST_SRAIW_INSN_I(MAILBOX1,sraiw,op1,10,result,testnumber,int32_t,int32_t);}
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 64 bit: z.roli");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_CUSTOM_INSN_I64_SPIKE(z.roli, op1, 972, result, exp_result, testnumber);
	print_test_results_roli(testnumber, op1, imm, result, exp_result); }
	testnumber++;
{	TEST_CUSTOM_INSN_I64_SPIKE(z.roli, op1, 736, result, exp_result, testnumber);
	print_test_results_roli(testnumber, op1, imm, result, exp_result); }
	testnumber++;
{	TEST_CUSTOM_INSN_I64_SPIKE(z.roli, op1, -786, result, exp_result, testnumber);
	print_test_results_roli(testnumber, op1, imm, result, exp_result); }
	testnumber++;
{	TEST_CUSTOM_INSN_I64_SPIKE(z.roli, op1, -767, result, exp_result, testnumber);
	print_test_results_roli(testnumber, op1, imm, result, exp_result); }
	testnumber++;
{	TEST_CUSTOM_INSN_I64_SPIKE(z.roli, op1, 980, result, exp_result, testnumber);
	print_test_results_roli(testnumber, op1, imm, result, exp_result); }
	testnumber++;
#else
{	TEST_CUSTOM_INSN_I64(MAILBOX1, z.roli, op1, 972, result, testnumber); }
	testnumber++;
{	TEST_CUSTOM_INSN_I64(MAILBOX1, z.roli, op1, 736, result, testnumber); }
	testnumber++;
{	TEST_CUSTOM_INSN_I64(MAILBOX1, z.roli, op1, -786, result, testnumber); }
	testnumber++;
{	TEST_CUSTOM_INSN_I64(MAILBOX1, z.roli, op1, -767, result, testnumber); }
	testnumber++;
{	TEST_CUSTOM_INSN_I64(MAILBOX1, z.roli, op1, 980, result, testnumber); }
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction 64 bit: z.rori");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_CUSTOM_INSN_I64_SPIKE(z.rori, op1, 798, result, exp_result, testnumber);
	print_test_results_rori(testnumber, op1, imm, result, exp_result); }
	testnumber++;
{	TEST_CUSTOM_INSN_I64_SPIKE(z.rori, op1, 1866, result, exp_result, testnumber);
	print_test_results_rori(testnumber, op1, imm, result, exp_result); }
	testnumber++;
{	TEST_CUSTOM_INSN_I64_SPIKE(z.rori, op1, 387, result, exp_result, testnumber);
	print_test_results_rori(testnumber, op1, imm, result, exp_result); }
	testnumber++;
{	TEST_CUSTOM_INSN_I64_SPIKE(z.rori, op1, 1745, result, exp_result, testnumber);
	print_test_results_rori(testnumber, op1, imm, result, exp_result); }
	testnumber++;
{	TEST_CUSTOM_INSN_I64_SPIKE(z.rori, op1, 1414, result, exp_result, testnumber);
	print_test_results_rori(testnumber, op1, imm, result, exp_result); }
	testnumber++;
#else
{	TEST_CUSTOM_INSN_I64(MAILBOX1, z.rori, op1, 798, result, testnumber); }
	testnumber++;
{	TEST_CUSTOM_INSN_I64(MAILBOX1, z.rori, op1, 1866, result, testnumber); }
	testnumber++;
{	TEST_CUSTOM_INSN_I64(MAILBOX1, z.rori, op1, 387, result, testnumber); }
	testnumber++;
{	TEST_CUSTOM_INSN_I64(MAILBOX1, z.rori, op1, 1745, result, testnumber); }
	testnumber++;
{	TEST_CUSTOM_INSN_I64(MAILBOX1, z.rori, op1, 1414, result, testnumber); }
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction : z.mvir");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_CUSTOM_INSN_U_SPIKE(z.mvir, 0x45dae, result, exp_result, testnumber);
	print_test_results_mvir(testnumber, imm, result, exp_result); }
	testnumber++;
{	TEST_CUSTOM_INSN_U_SPIKE(z.mvir, 0xc0cd6, result, exp_result, testnumber);
	print_test_results_mvir(testnumber, imm, result, exp_result); }
	testnumber++;
{	TEST_CUSTOM_INSN_U_SPIKE(z.mvir, 0x190e2, result, exp_result, testnumber);
	print_test_results_mvir(testnumber, imm, result, exp_result); }
	testnumber++;
{	TEST_CUSTOM_INSN_U_SPIKE(z.mvir, 0xb777e, result, exp_result, testnumber);
	print_test_results_mvir(testnumber, imm, result, exp_result); }
	testnumber++;
{	TEST_CUSTOM_INSN_U_SPIKE(z.mvir, 0x50a94, result, exp_result, testnumber);
	print_test_results_mvir(testnumber, imm, result, exp_result); }
	testnumber++;
#else
{	TEST_CUSTOM_INSN_U(z.mvir, 0x45dae, result, testnumber); }
	testnumber++;
{	TEST_CUSTOM_INSN_U(z.mvir, 0xc0cd6, result, testnumber); }
	testnumber++;
{	TEST_CUSTOM_INSN_U(z.mvir, 0x190e2, result, testnumber); }
	testnumber++;
{	TEST_CUSTOM_INSN_U(z.mvir, 0xb777e, result, testnumber); }
	testnumber++;
{	TEST_CUSTOM_INSN_U(z.mvir, 0x50a94, result, testnumber); }
	testnumber++;
#endif


#ifdef SPIKE_RUN
	printf("\n------------------------------");
	printf("\nTest/> Instruction : z.mviru");
	printf("\n------------------------------\n");
#endif
#ifdef SPIKE_RUN
{	TEST_CUSTOM_INSN_U_SPIKE_U(z.mviru, 0x97cd8, result, exp_result, testnumber);
	print_test_results_mviru(testnumber, imm, result, exp_result); }
	testnumber++;
{	TEST_CUSTOM_INSN_U_SPIKE_U(z.mviru, 0xc0690, result, exp_result, testnumber);
	print_test_results_mviru(testnumber, imm, result, exp_result); }
	testnumber++;
{	TEST_CUSTOM_INSN_U_SPIKE_U(z.mviru, 0x4c7ff, result, exp_result, testnumber);
	print_test_results_mviru(testnumber, imm, result, exp_result); }
	testnumber++;
{	TEST_CUSTOM_INSN_U_SPIKE_U(z.mviru, 0xec24e, result, exp_result, testnumber);
	print_test_results_mviru(testnumber, imm, result, exp_result); }
	testnumber++;
{	TEST_CUSTOM_INSN_U_SPIKE_U(z.mviru, 0x57031, result, exp_result, testnumber);
	print_test_results_mviru(testnumber, imm, result, exp_result); }
	testnumber++;
#else
{	TEST_CUSTOM_INSN_U_U(z.mviru, 0x97cd8, result, testnumber); }
	testnumber++;
{	TEST_CUSTOM_INSN_U_U(z.mviru, 0xc0690, result, testnumber); }
	testnumber++;
{	TEST_CUSTOM_INSN_U_U(z.mviru, 0x4c7ff, result, testnumber); }
	testnumber++;
{	TEST_CUSTOM_INSN_U_U(z.mviru, 0xec24e, result, testnumber); }
	testnumber++;
{	TEST_CUSTOM_INSN_U_U(z.mviru, 0x57031, result, testnumber); }
	testnumber++;
#endif


return testnumber;}
void test_sb_lb_type(int k)
{
uint64_t base_addrs = START_ADDRS + 0x800;
  int64_t *addrs_pt = base_addrs ;
volatile int testnumber=k; 
#ifdef SPIKE_RUN
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 1959, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , -198, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lb , op1,op2 , op3 , 1777, result, exp_result, testnumber , int8_t ,int8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
#else
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 1959, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , -198, result, testnumber ,int8_t , int8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lb , 1777, result, testnumber ,int8_t , int8_t );}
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
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 1587, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 739, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sb , lbu , op1,op2 , op3 , 1263, result, exp_result, testnumber , uint8_t ,uint8_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
#else
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 1587, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 739, result, testnumber ,uint8_t , uint8_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sb ,lbu , 1263, result, testnumber ,uint8_t , uint8_t );}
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
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , 364, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1858, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lh , op1,op2 , op3 , -1370, result, exp_result, testnumber , int16_t ,int16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
#else
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , 364, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1858, result, testnumber ,int16_t , int16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lh , -1370, result, testnumber ,int16_t , int16_t );}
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
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 1544, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , 1594, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sh , lhu , op1,op2 , op3 , -1264, result, exp_result, testnumber , uint16_t ,uint16_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
#else
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 1544, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , 1594, result, testnumber ,uint16_t , uint16_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sh ,lhu , -1264, result, testnumber ,uint16_t , uint16_t );}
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
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 772, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 280, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lw , op1,op2 , op3 , 1880, result, exp_result, testnumber , int32_t ,int32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
#else
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 772, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 280, result, testnumber ,int32_t , int32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lw , 1880, result, testnumber ,int32_t , int32_t );}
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
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -1644, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , -1296, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sw , lwu , op1,op2 , op3 , 1072, result, exp_result, testnumber , uint32_t ,uint32_t);
	PRINT_LOAD_STORE_TEST_RESULT_IU(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
#else
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -1644, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , -1296, result, testnumber ,uint32_t , uint32_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sw ,lwu , 1072, result, testnumber ,uint32_t , uint32_t );}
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
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , -872, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 224, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
 {	TEST_LOAD_STORE_INSN_I_SPIKE(sd , ld , op1,op2 , op3 , 1408, result, exp_result, testnumber , int64_t ,int64_t);
	PRINT_LOAD_STORE_TEST_RESULT_IS(testnumber, op1, op2,op3 , result, exp_result);} 
	testnumber++;
#else
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , -872, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 224, result, testnumber ,int64_t , int64_t );}
	testnumber++;
 addrs_pt = base_addrs ; 
base_addrs += 0x1000 ; 
{	TEST_LOAD_STORE_INSN_I( MAILBOX1, sd ,ld , 1408, result, testnumber ,int64_t , int64_t );}
	testnumber++;
#endif
}


#endif /* UI_TEST_SANITY_ISA_1_H */
