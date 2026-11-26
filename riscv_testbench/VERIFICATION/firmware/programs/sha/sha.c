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
* File Name : sha.c

* Purpose :

* Creation Date : 22-03-2023

* Last Modified : Wed 22 Mar 2023 04:38:25 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

#include <stdio.h>
#include <stdlib.h>
#include <limits.h>             /*!< Datatype limit         */
#include <stdint.h>             /*!< Standarad Integer type */
#include "print.h"              /*!< Mailbox print library  */
#include "linker.h"             /*!< Linker symbols library */
#include "mailbox.h"            /*!< Mailbox access library */
//#include "testmacro.h"          /*!< Test macros            */
#include "sha.h"          /*!<   sha header file            */


#ifdef SPIKE_RUN
#include "data.h"               /*!< Testbench created data */
#endif

/* Note: TEST_COUNT indicates number of test for each tests. e.g. TEST_COUNT number
   of tests for uint8_t Addition, TEST_COUNT number of tests for int8_t Addition, etc*/
#define TEST_COUNT     (2)    /*!< Test count             */
#define DATA_SET        (10)     /*!< arr[10]       */
#define TEST_TYPES      (1)     /*!< sha  */


/* Array to store the operand1, operand2 and actual result */
uint32_t actual_result[TEST_COUNT*DATA_SET*TEST_TYPES] __attribute((section(".results"))) = {0,};
//#include "ui_test.h"          /*!< Test macros            */


/* Main function */
int main(void)
{

//////////////////////////////////////////// Assembly addition Tests Part 2 //////////////////////////////////////
//

    volatile int count  =0;

    #ifdef SPIKE_RUN
	printf("\nTest/> secure hash algorithm\n");
        printf("----------------------------------- \n");

    #endif

    for(int testnumber=(TEST_COUNT*count)+1;testnumber<=((TEST_COUNT*count)+TEST_COUNT);testnumber++)
    {
         #ifdef SPIKE_RUN
            SHA_SPIKE( testnumber,arr1,text1,corehash,spikehash,out);      
			printf("secure hash algorithm %d \n",testnumber);
        	#else
           		 random_text_sha(MAILBOX1,text,testnumber,arr,str,buf);
                 z_printf("\narr=%d\n",arr);
    #endif

    }
    
	
	mailbox_send_request(MAILBOX1, MEM_DUMP);
	mailbox_send_request(MAILBOX2, (TEST_COUNT* 80));

	mailbox_send_request(MAILBOX1, END_SIM);
	mailbox_send_request(MAILBOX2, error_cnt);
	return 0;



}

