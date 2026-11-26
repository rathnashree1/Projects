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
* File Name : csr_read_write.c

* Purpose :

* Creation Date : 26-03-2023

* Last Modified : Tue 28 Mar 2023 03:10:34 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

#include<stdio.h>  
#include <stdlib.h>
#include <limits.h>             /*!< Datatype limit         */
#include <stdint.h>             /*!< Standarad Integer type */
#include "print.h"              /*!< Mailbox print library  */
#include "linker.h"             /*!< Linker symbols library */
#include "mailbox.h" 

//const unsigned int abc = 0x1234; 

//int BASE_ADDR = 0x40000000; // 32 bit 

//char addr1 = 0x12;// 8 bit 

//short addr2 = 0x1234; // 16 bit 

 
//unsigned int data_1 = 0x60008000; // 32 bit 

//unsigned int data_2; 
   
int main() { 


    volatile uint8_t *ptr;

    volatile uint8_t data = 0x12;

		 
   ptr = (volatile uint8_t *)0x810;
   // *((volatile uint32_t *)0x0800) = data;
   *ptr = data;

   z_printf("\nZIC_CFG[%d] = %d\n",ptr,*ptr );

     
   mailbox_send_request(MAILBOX1, END_SIM);
   mailbox_send_request(MAILBOX2, error_cnt);

   return 0;


	/*	unsigned int * dma_source_addr = (unsigned int * ) 0x80000040; // DMA_SOURCE_ADDR 

		 

		unsigned int * pass_fail       = (unsigned int * ) 0xF0000000; 

		 

		*dma_source_addr  = data_1; // write 

		 

		//0001_0110_0000_1111_0001_0110_0000_1111 

		 

		// or 

		*dma_source_addr  = 0x60008000; // write 

		 

		data_2 = *dma_source_addr; // read 

		 

		if(data_1 == data_2) 

			*pass_fail = 0xABCDABCD ; 

		else 

            *pass_fail = 0xDEADDEAD ; 

  */

} 

 

