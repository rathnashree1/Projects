#include <stdio.h>
#include <stdlib.h>
#include <limits.h>             /*!< Datatype limit         */
#include <stdint.h>             /*!< Standarad Integer type */
#include "print.h"              /*!< Mailbox print library  */
#include "linker.h"             /*!< Linker symbols library */
#include "mailbox.h"            /*!< Mailbox access library */

/* Main function */

int main(void)
{
   volatile uint32_t *ptr,*ptr1,*ptr2;
   volatile  uint8_t op1,op2;
   volatile uint32_t rslt;
    ptr = 0x48110;
    ptr1 = 0x48000;
    ptr2 = 0x48108;

    //ptr = &x;
    //op1 = (uint8_t)generate_random_num(MAILBOX1);
    //mailbox_send_request(MAILBOX1,REQ_RAND);
    //mailbox_set_flag(MAILBOX1);
	//wait_until_flag_unset(MAILBOX1);
    //op1 = (MailboxREAD) MAILBOX->MAILBOX1_MSG; 
    //op1 = *ptr1; 


    //mailbox_send_request(MAILBOX1,REQ_RAND);
    *ptr1 = 0XEEAAEEAA;
    //mailbox_set_flag(MAILBOX1);
    *ptr2 = 0XDEEDBEEF;
	//wait_until_flag_unset(MAILBOX1);
    while(*ptr2!=0x11223344);
    op1 = *ptr1; 
    *ptr = op1;
    
    //mailbox_send_request(MAILBOX1,REQ_RAND);
    *ptr1 = 0XEEAAEEAA;
    //mailbox_set_flag(MAILBOX1);
    *ptr2 = 0XDEEDBEEF;
	//wait_until_flag_unset(MAILBOX1);
    while(*ptr2!=0x11223344);
    op2 = *ptr1; 
    *(ptr+1) = op2;
    
    rslt = *(ptr)+*(ptr+1);
    *(ptr+2) = rslt;
    z_printf("op1=%x\n",op1);
    z_printf("op2=%x\n",op2);
    z_printf("rslt=%x\n",rslt);
//asm volatile("lw	a5,-24(s0)");  
//asm volatile("lw	a5,0(a5)");
//asm volatile("nop");  
//asm volatile("sw	a5,-32(s0)" );


    //MAILBOX->MAILBOX1_FLG = SET_FLAG;


//    op2 = (uint8_t)generate_random_num(MAILBOX2); 
//    x = 5;
//    op2 = (uint8_t)generate_random_num(MAILBOX2); 
    //*ptr = op1;
//    op2 = (uint8_t)generate_random_num(MAILBOX2); 
//    ptr =ptr +1;
//    *ptr = op2;
//    ptr =ptr +1;

//    op1 = (uint8_t)generate_random_num(MAILBOX1); 
//    op2 = (uint8_t)generate_random_num(MAILBOX2); 
//
//
//    op1 = (uint8_t)generate_random_num(MAILBOX1); 
//    op2 = (uint8_t)generate_random_num(MAILBOX2); 
//
//    op1 = (uint8_t)generate_random_num(MAILBOX1); 
//    op2 = (uint8_t)generate_random_num(MAILBOX2); 
//
//    op1 = (uint8_t)generate_random_num(MAILBOX1); 
//    op2 = (uint8_t)generate_random_num(MAILBOX2);
//
//    
    
    z_printf("I'm done!!!\n");
    mailbox_send_request(MAILBOX1, END_SIM);
	mailbox_send_request(MAILBOX2, error_cnt);

    while(1);

	return 0;
}



