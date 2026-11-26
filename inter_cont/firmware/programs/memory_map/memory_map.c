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
* File Name : memory_map.c

* Purpose :

* Creation Date : 07-09-2023

* Last Modified : Fri 08 Sep 2023 11:06:08 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

#include <stdio.h>          // Standard Input Output Library
#include <stdlib.h>         // Standard Library
#include "print.h"          // Print Function Library
#include "linker.h"         // Linker Symbols Library
#include "mailbox.h"        // Mailbox Function Library

typedef struct Config_data{
    volatile int deviceID;
    volatile int voltageThreshold;
    }config_data;


typedef struct Sensor_Data{
    volatile int sensorID;
    volatile int sensorValue;
    }sensor_data;


#define CONFIG_DATA_START ((config_data*) 0x58000)
#define SENSOR_DATA_START ((sensor_data*) 0x58200)

int main(){
    config_data cfg;
    sensor_data sen;
    int * ptr_1 = &cfg.deviceID;
    int * vtg   = &cfg.voltageThreshold;
    int * ptr_2 = &sen.sensorID;

    *ptr_1 = 1234; 
    *vtg = 57; 
    *ptr_2 = 9876;

    z_printf("The config address is %x\n",&(CONFIG_DATA_START->deviceID));
    z_printf("Config Written data = %d\n", cfg.deviceID);

    z_printf("The voltage is %x\n",&(CONFIG_DATA_START->voltageThreshold));
    z_printf("Voltage threshold = %d\n", cfg.voltageThreshold);

    z_printf("The sensor address is %x\n",&(SENSOR_DATA_START->sensorID));
    z_printf("Sensor Written data = %d\n", sen.sensorID);


    mailbox_send_request(MAILBOX1, END_SIM);
    mailbox_send_request(MAILBOX2, error_cnt); 
return 0;

}

