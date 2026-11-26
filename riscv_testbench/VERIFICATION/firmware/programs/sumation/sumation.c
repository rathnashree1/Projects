#include<stdio.h>
#include<stdint.h>
#include<math.h>
#include "print.h"
#include "linker.h"
#include "mailbox.h"


int main()
{
        uint8_t op1,op2;
        uint16_t sum;
        op1 = (uint8_t)generate_random_num(MAILBOX1);
        op2 = (uint8_t)generate_random_num(MAILBOX2);
         z_printf("HELLO");
        z_printf(" op1 = %h op2=%h",op1,op2 );

     mailbox_send_request(MAILBOX1, END_SIM);
	mailbox_send_request(MAILBOX2, error_cnt);
}

