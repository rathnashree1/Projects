#include <stdio.h>

#include "print.h"
#include "linker.h"
#include "mailbox.h"


void main()
{    

/*z_printf("The quick brown fox jumps over the lazy dog while the zany vampire quirkily exclaims, 'Jump, wizards!' as the xylophone softly produces mesmerizing melodies, creating a symphony of keys across the keyboard.\n");
z_printf("Pneumonoultramicroscopicsilicovolcanoconiosis\n");
z_printf("The @quick #brown $fox %jumps ^over &the *lazy (dog) with _1234567890-=~[{]}+|;:',<.>/?`! symbols.\n");*/

    char temp[50] = "SaiKumar";

    z_printf("%c", temp[0]);
    z_printf("%c", temp[1]);
    z_printf("%c", temp[2]);
    z_printf("%c", temp[3]);
    z_printf("%c", temp[4]);
    

            generate_random_num(MAILBOX1);

    
      generate_random_num(MAILBOX2);
   
     mailbox_send_request(MAILBOX1, END_SIM);
	mailbox_send_request(MAILBOX2, error_cnt);
 
    

}

  
  
