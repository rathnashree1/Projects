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
* File Name :

* Purpose :

* Creation Date : 01-09-2023

* Last Modified : Fri 01 Sep 2023 11:33:06 AM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/
#include <stdio.h>          
#include <stdlib.h>         
#include "print.h"        
#include "linker.h"         
#include "mailbox.h"       

#define CONFIG_START          0x58000
#define CONFIG_END            0x58100
#define SENSOR_START          0x58200
#define SENSOR_END            0x58300
#define CONTROL_FLAGS_START   0x58400
#define CONTROL_FLAGS_END     0x58500
#define OUTPUT_DATA_START     0x58600
#define OUTPUT_DATA_END       0x58700
#define EXCEPTION_ZONE_START  0x90000  
#define EXCEPTION_ZONE_END    0x90100

 struct config_data{
           int device_id = 1234;
           int d_value     = 5.7;
};

 struct sensor_data{
           int sensor_id   = 9786;
           int s_value     = 102.7;
};

 struct output_data{
           int data_id     = 5678;
           int o_value     = 42.8;
};

void main(){
        
        struct config_data c;
        struct sensor_data s;
        struct output_data o;

        o.o_value = s.s_value;

        z_printf("Output value = %d",o.o_value);
         mailbox_send_request(MAILBOX1, END_SIM);
	mailbox_send_request(MAILBOX2, error_cnt);

}





