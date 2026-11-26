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
* File Name : hello_zprintf.c

* Purpose :

* Creation Date : 21-08-2023

* Last Modified : Wed 06 Sep 2023 10:41:15 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/



#include<stdio.h>
#include<stdlib.h>
#include"print.h"
#include"mailbox.h"
#include"linker.h"



typedef struct ConfigData{
                           volatile uint32_t deviceID;
                           volatile float voltageThreshold;
                         } con_data;

#define ConfigData_StartAdd ((con_data*) 0x58000)


typedef struct SensorData{
                           volatile uint32_t sensorID ;
                           volatile float sensorvalue ;
                         } sen_data;

#define SensorData_StartAdd ((sen_data*) 0x58200)


typedef struct ControlFlag{
                           volatile char flagname;
                           volatile uint32_t flagvalue;
                         } con_flag;

#define ControlFlag_StartAdd ((con_flag*) 0x58400)


typedef struct OputputData{
                           volatile uint32_t outputID;
                           volatile float outputvalue;
                         } out_data;


#define OutputData_StartAdd ((out_data*) 0x58600)

    // Creating objects for structures
   con_data c_data;
   sen_data s_data;
   con_flag c_flag;
   out_data o_data;

void config_write()
{
    c_data.deviceID = 1234;
    c_data.voltageThreshold = 5.7;
}


void sensor_write()
{
    s_data.sensorID = 9876;
    s_data.sensorvalue = 11;
}


void control_write()
{
    c_flag.flagname = "NAME";
    c_flag.flagvalue = 102.45;
    z_printf("Register_Address = %c\n",&(ControlFlag_StartAdd -> flagname));
    z_printf("Register_Data = %f\n",o_data.outputvalue); 

}



int main()
{

   //Initializing structures to their respective start address
   uint32_t *ptr1 = &c_data.deviceID;
   uint32_t *ptr2 = &s_data.sensorID;
   uint32_t *ptr3 = &c_flag.flagname;
   uint32_t *ptr4 = &o_data.outputID;

   control_write();
   config_write();

  while(ptr2 <= 0x58300)
    {
        sensor_write();
        o_data.outputvalue = s_data.sensorvalue ;
        ptr2++;
        z_printf("Register_Address = %x\n",&(OutputData_StartAdd -> outputvalue));
        z_printf("Register_Data = %f\n",o_data.outputvalue); 

    }


    
    mailbox_send_request(MAILBOX1, END_SIM);
    mailbox_send_request(MAILBOX2, error_cnt); 
return 0;
}


/*

void main()
{
        z_printf("Hello from Chandrayaan3.\n I have successfully landed on moon.\n");
        mailbox_send_request(MAILBOX1, END_SIM);
        mailbox_send_request(MAILBOX2, error_cnt);
}

*/






