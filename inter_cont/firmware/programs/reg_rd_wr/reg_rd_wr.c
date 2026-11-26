//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////Copyright © 2022 Vivartan Technologies., All rights reserved////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//                                                                                                              //
//All works published under Zilla_Gen_0 by Vivartan Technologies is copyrighted by the Association and ownership// 
//of all right, title and interest in and to the works remains with Vivartan Technologies. No works or documents//
//published under Zilla_Gen_0 by Vivartan Technologies may be reproduced,transmitted or copied without the expre//
//-ss written permission of Vivartan Technologies will be considered as a violations of Copyright Act and it may//
//lead to legal action.                                                                                         //
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/*////////////////////////////////////////////////////////////////////////////////////////////////////////////////
* File Name : reg_rd_wr.c

* Purpose :

* Creation Date : 23-06-2023

* Last Modified : Sat 24 Jun 2023 11:15:27 AM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/


#include<stdio.h>
#include<stdint.h>
#include<limits.h>
#include<stdlib.h>
#include "print.h"
#include "linker.h"
#include "mailbox.h"

int main(void)
{

 //  int addr, i;
    z_printf("Register Write");
    
  //  *(volatile uint32_t *) addr =  *(volatile uint32_t *) 0x48200;

  //  for (i=0; i<=1000; i = i+40)
 //   {
 //   *(addr+i) = i ;
     *((volatile uint32_t *) 0x48200) = 0x123456;
     *((volatile uint16_t *) 0x48300) = 0x4567   ;
     *((volatile uint8_t *) 0x48400)  = 0x89     ;
     *((volatile uint8_t *) 0x4)      = 0x9     ;


    //z_printf("Addr =  %d Data = %x \n",   *((volatile uint32_t *) addr, *((volatile uint32_t *) addr)));
     z_printf("Data at 48300 = %x\n", *((volatile uint32_t *) 0x48300));
     z_printf("Data at 48400 = %x\n", *((volatile uint32_t *) 0x48400));
     z_printf("Data at 4     = %x\n",  *((volatile uint32_t *) 0x4));
   
    //}




mailbox_send_request(MAILBOX1, END_SIM);
mailbox_send_request(MAILBOX2, error_cnt);

return 0;

}








