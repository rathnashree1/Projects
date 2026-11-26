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
* File Name : c_pointer_task.c

* Purpose :

* Creation Date : 25-09-2023

* Last Modified : Tue 26 Sep 2023 04:12:11 PM IST

* Created By :  

///////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

#include<stdio.h>
#include<stdlib.h>
#include<stdint.h>
#include "linker.h"
#include "mailbox.h"
#include "print.h"

int main() 
{

    volatile uint64_t *ptr;
    //volatile uint64_t data_value;
    volatile uint64_t i;
    
    //ptr        = 0X0000000000087d20; // initial address
    ptr        = 0X0000000000048120; // initial address
    
    i=1;
   // for(i=0;i<5;i++) 
   while(ptr <= 0X0000000000087FFC)
    {    

     // data_value = *ptr;           // reading value in address to data_value variable
     // data_value = 0X23456789 + i; //random data_value
     // 
     // z_printf("value at addr %x\t is %x\t and data_value is %x\n",ptr,*ptr,data_value);

     // *ptr       = data_value; // writing random data_value to the address

     // z_printf("value at addr %x\t is %x\t and data_value is %x\n",ptr,*ptr,data_value);


      z_printf("Data Memory location No:%d\nData[%x]=%x \n\n ",i,ptr,*ptr);
      //z_printf("value of addr %x\n ",ptr);

      *ptr = 0x1234567887654320+i;
      z_printf("Data Memory location No:%d\nData[%x]=%x \n\n ",i,ptr,*ptr);
      ptr = ptr + 0x80;
      i++;

      if(ptr > 0X0000000000087FFC)
          break;


    }
        
    mailbox_send_request(MAILBOX1,END_SIM);
    mailbox_send_request(MAILBOX2,error_cnt);

    return 0;

}
