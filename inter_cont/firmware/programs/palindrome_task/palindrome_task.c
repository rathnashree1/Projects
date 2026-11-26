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
* File Name : palindrome_task.c

* Purpose :

* Creation Date : 28-09-2023

* Last Modified : Thu 28 Sep 2023 12:32:00 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

#include<stdio.h>
#include<stdlib.h>
#include<stdint.h>
#include "linker.h"
#include "mailbox.h"
#include "print.h"

int main()
{
    uint32_t number,actual_num,palin_num,reminder;
    int i;
    number = (uint32_t)generate_random_num(MAILBOX1);
    actual_num = number;

    z_printf("number = %d\t,actual_num = %d\n",number,actual_num);

    while(number != 0)
    {
        reminder = number % 10;
        palin_num = (palin_num * 10) + reminder;
        number = number / 10;      
    }
               
    z_printf("palin_num = %d\n",palin_num);

    if(palin_num == actual_num)
    {
        z_printf("it is a palindrome number");    
    }
    else
    {
        z_printf("it is not a palindrome number");
    }    


    mailbox_send_request(MAILBOX1,END_SIM);
    mailbox_send_request(MAILBOX2,error_cnt);

    return 0;
}



