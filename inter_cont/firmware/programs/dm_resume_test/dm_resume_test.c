
#include <stdio.h>    /* Standard IO            */

int main(){
        int a, b, c;

    asm ("EBREAK") ;   //Comment this while running openocd
 //  a = b+ c ;
    asm ("EBREAK") ;   //Comment this while running openocd 
   // a = a +c ;
    asm ("EBREAK") ;   //Comment this while running openocd 
   // b = a-b ;
    asm ("EBREAK") ;   //Comment this while running openocd 

    return 0;
}
