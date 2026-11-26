//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////Copyright © 2022 PravegaSemi PVT LTD., All rights reserved//////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//                                                                                                              //
//All works published under Zilla_Gen_0 by PravegaSemi PVT LTD is copyrighted by the Association and ownership  // 
//of all right, title and interest in and to the works remains with PravegaSemi PVT LTD. No works or documents  //
//published under Zilla_Gen_0 by PravegaSemi PVT LTD may be reproduced,transmitted or copied without the express//
//written permission of PravegaSemi PVT LTD will be considered as a violations of Copyright Act and it may lead //
//to legal action.                                                                                         //
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/*////////////////////////////////////////////////////////////////////////////////////////////////////////////////
* File Name : and_op.c

* Purpose :

* Creation Date : 08-11-2023

* Last Modified : Wed 08 Nov 2023 02:54:03 PM IST

* Created By :  RR

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

#include <stdio.h>
#include <stdlib.h>
#include <limits.h>             /*!< Datatype limit         */
#include <stdint.h>             /*!< Standarad Integer type */
#include "print.h"              /*!< Mailbox print library  */
#include "linker.h"             /*!< Linker symbols library */
#include "mailbox.h"            /*!< Mailbox access library */
//#include "testmacro.h"          /*!< Test macros            */
#include "c_testmacro.h"          /*!< Test macros            */

#ifdef SPIKE_RUN
#include "data.h"               /*!< Testbench created data */
#endif

/* Note: TEST_COUNT indicates number of test for each tests. e.g. TEST_COUNT number
   of tests for uint8_t Addition, TEST_COUNT number of tests for int8_t Addition, etc*/
#define TEST_COUNT     (5)    /*!< Test count             */
#define DATA_SET        (3)     /*!< op1, op2, result       */
#define TEST_TYPES      (1)     /*!< 8u,8s,16u,16s,32u,32s  */
#define TEST_THREE     (150)	//TEST_THREE(is12)x2xTEST_COUNT 


/* Array to store the operand1, operand2 and actual result */
uint32_t actual_result[TEST_COUNT*DATA_SET*TEST_TYPES] __attribute((section(".results"))) = {0,};

extern uint8_t _AND_TEST_U8_;

int main(void)
{

        z_printf(" started with the and operation");

   for(int testnumber=1 ;testnumber <=2 ; testnumber++)
    {
    #ifdef SPIKE_RUN
        C_AND_TEST_U8_SPIKE(op1_8u,op2_8u,result_8u_full,result_8u_tb,testnumber);
        C_PRINT_RESULT_AND_U(op1_8u,op2_8u,result_8u_full,result_8u_tb,testnumber);
    #else 
        C_AND_TEST_U8(MAILBOX1,op1_8u,op2_8u,result_8u_full,testnumber);
    #endif
    }

    
  // for(int testnumber=1 ;testnumber <=2 ; testnumber++)
  //  {
  //  #ifdef SPIKE_RUN
  //      C_AND_TEST_U8_SPIKE(op1_8u,op2_8u,result_8u_full,result_8u_tb,testnumber);
  //      C_PRINT_RESULT_AND_U(op1_8u,op2_8u,result_8u_full,result_8u_tb,testnumber);
  //  #else 
  //      C_AND_ASM_TEST_U8(MAILBOX1,op1_8u,op2_8u,result_8u_full,testnumber);
  //  #endif
  //  }

mailbox_send_request(MAILBOX1, END_SIM);
mailbox_send_request(MAILBOX2, error_cnt);
return 0;

} 
