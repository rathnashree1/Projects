/*
**
*******************************************************************************
**
** Addition program for ZILLA. Adds 2 variables and prints the result
**
*******************************************************************************
*/

#include <stdio.h>
#include <stdlib.h>
#include <limits.h>             /*!< Datatype limit         */
#include <stdint.h>             /*!< Standarad Integer type */
#include "print.h"              /*!< Mailbox print library  */
#include "linker.h"             /*!< Linker symbols library */
#include "mailbox.h"            /*!< Mailbox access library */
#include "testmacro.h"          /*!< Test macros            */
//#include "c_testmacro.h"          /*!< Test macros            */


#ifdef SPIKE_RUN
#include "data.h"               /*!< Testbench created data */
#endif

/* Note: TEST_COUNT indicates number of test for each tests. e.g. TEST_COUNT number
   of tests for uint8_t Addition, TEST_COUNT number of tests for int8_t Addition, etc*/
#define TEST_COUNT     (5)    /*!< Test count             */
#define DATA_SET        (3)     /*!< op1, op2, result       */
#define TEST_TYPES      (1)     /*!< 8u,8s,16u,16s,32u,32s  */
#define TEST_THREE     (150)	//TEST_THREE(is12)x2xTEST_COUNT 

//#define C_ADD_TEST_U8(mb,oper1,oper2,rslt_full,tn); \
//					  volatile uint8_t oper1, oper2; \
//	                                  volatile uint16_t rslt_full; \
//                                          oper1 = (uint8_t)generate_random_num(mb); \
//                                          oper2 = (uint8_t)generate_random_num(mb); \
//                                          actual_result[(tn-1)*2 + 0] = oper1; \
//                                          actual_result[(tn-1)*2 + 1] = oper2; \

//#define C_ADD_TEST_U8(mb,oper1,oper2,rslt_full,tn); \
//					  uint8_t oper1, oper2; \
//	                                  uint16_t rslt_full; \
//                                          oper1 = (uint8_t)generate_random_num(mb); \
//                                          oper2 = (uint8_t)generate_random_num(mb); \
//                                          actual_result[(tn-1)*2 + 0] = oper1; \
//                                          actual_result[(tn-1)*2 + 1] = oper2; \


/* Array to store the operand1, operand2 and actual result */
uint32_t actual_result[TEST_COUNT*DATA_SET*TEST_TYPES] __attribute((section(".results"))) = {0,};
//#include "ui_test.h"          /*!< Test macros            */

/* Main function */
int main(void)
{
	/* test case status */
//	volatile int testnumber   = 1;
//	volatile int testtypenum  = 0;
//    volatile uint32_t *ptr;

    volatile uint8_t op1,op2;
    volatile uint16_t rslt; 
    
//    volatile uint8_t op1_u8;
//    volatile uint16_t op1_u16;
//    
//    volatile uint8_t op2_u8;
//    volatile uint16_t op2_u16;
//    
//    volatile uint16_t rslt_16;
//    volatile uint32_t rslt_32;
//////////////////////////////////////////// Assembly addition Tests Part 2 //////////////////////////////////////
//
/*
#ifdef SPIKE_RUN
	printf("\nTest/> Assembly addition tests uint8t:\n");
	printf("\n-------------------------------------\n");
#endif
	//////////////////////////////// addition Test uint8_t //////////////////////////////
	//testtypenum++;
	for(int testnumber = 1+testtypenum*TEST_COUNT; testnumber <= TEST_COUNT*(1+testtypenum); testnumber++)
	{
#ifdef SPIKE_RUN	
		ADD_TEST_U8_SPIKE(op1_8u,op2_8u,result_16u_full,result_16u_tb,testnumber);
		PRINT_RESULT_ADD_U(op1_8u,op2_8u,result_16u_tb,result_16u_full,testnumber,uint8_t);
#else
		ADD_TEST_U8(MAILBOX1,op1_8u,op2_8u,result_16u_full,testnumber);
#endif
	}
*/

    
//    for(int testnumber=1;testnumber<2;testnumber++)
//    {
//        C_ADD_TEST_U8(MAILBOX1,op1_8u,op2_8u,result_16u_full,testnumber);
//    }




//    ptr = 0x48110;
    for(int i = 1; i<=5;i++)
    {   
//        *ptr= generate_random_num(MAILBOX1);
//        ptr++;
        
        
        op1     = (uint8_t)generate_random_num(MAILBOX1);
        op2     = (uint8_t)generate_random_num(MAILBOX1);
        rslt    = op1 + op2 ;
        actual_result[(i-1)*3+0] = op1;
        actual_result[(i-1)*3+1] = op2;
        actual_result[(i-1)*3+2] = rslt;
        //z_printf("\n\nop1:%x\nop2:%x\nresult:%x+%x=%x\n\n",actual_result[(i-1)*3+0],actual_result[(i-1)*3+1],actual_result[(i-1)*3+0],actual_result[(i-1)*3+1],actual_result[(i-1)*3+2] );
        //z_printf("op1:%x\n",op1);
        //z_printf("op2:%x\n",op2);
        //z_printf("rslt:%x\n",rslt);

   }



	mailbox_send_request(MAILBOX1, END_SIM);
	mailbox_send_request(MAILBOX2, error_cnt);
	return 0;
}
