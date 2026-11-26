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
* File Name :                       top_tb.sv

* Purpose :

* Creation Date : 20-11-2023

* Last Modified : Wed 06 Dec 2023 11:21:39 PM IST

* Created By :Rathnasree
////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

`timescale 1ns/1ps
//`include "define.svh"

// timescale -> time unit - 1ns and -> time precision is - 1ps //

// Tb top module //
module pkt_proc_ext_mem_tb_top;
     
    /*parameter DATA_WIDTH = 32;
    parameter PP_DEPTH = 9000;
    parameter ADDRESS_WIDTH = $clog2(PP_DEPTH);
    parameter ALMOST_FULL_VALUE = 12;
    parameter ALMOST_EMPTY_VALUE = 12;
    parameter EMPTY_DASRT = 0;*/

    // UVM Package //
    import              uvm_pkg::*;
    `include"uvm_macros.svh"

    // TB Package  //
    import  pkt_proc_ext_mem_pkg::*;



    logic   wr_rd_clock             =   0;
    
    //for clock generation calculations //
    real    timeperiod      =       $urandom_range(10,20); // 10 ns -> 100 Mhz
    real    dutycycle       =       $urandom_range(40,60);
    real    on_time         =       (timeperiod*dutycycle)/100;
    real    off_time        =       timeperiod - on_time; 
    
    //clock generation block//
    initial 
        begin
            // initially clk is 0 //
            wr_rd_clock     =   0;
            forever 
            begin
                    #off_time   wr_rd_clock     =   1;     // since initailly clock is 0 we need to wait off time period and then needs to make clock as 1 
                    #on_time    wr_rd_clock     =   0;     // since just before this clk is 1 we need to wait for on time period and then again  wait for off_timeperiod -> forever loop reapeats and we will get clock with required duty cycle and freqquency

            end
        end
    
    // Interface instance //
    pkt_proc_ext_mem_interface_tb  intf(wr_rd_clock);
    
    // Interface set in config Tb in the top module only and -> run test //
    initial     
        begin
            // setting the vitual interface in config DB  //
            // syntax -> uvm_config_db
            //      #(vitual interface_tb)     ---->   #(Type of value we are setting in config DB here its intf which is a type of ratelimiter_interface)
            //      ::                                  ---->   Scope resolution operator to access the uvm_config_db class set method from outside of this class
            //      set()                               ---->   it is method inside uvm-config_db class having 4 parameters 
            //      first parameter -> uvm_root()::get  ---->   this parameter is saying from which starting point our type specific information can be visble so that we can retrieve the same type specific information from the DB using get method
            //      2nd parameter "*"                   ---->   this is wild card entry stating that which pointthe data set in config db visible (or) to whoom / who are all can be able to access -> in this case * indicating from root node all components can have access to retrive the data inside th config db which are setting in the config db that is here we rae setting interface -> intf of type ratelimiter_inyterface -> so all the conponents can have a access to get the interface using get
            //      3 rd parameter                      ---->   
            uvm_config_db#(virtual pkt_proc_ext_mem_interface_tb)::set(uvm_root::get(),"*","virtual_interface",intf);

	        run_test();     // -> testcase execution starting point - this is a task, coded inside UVM library
				            // in this case : +UVM_TESTNAME="test_name" in command line   -> to run a specific testcase from the terminal

                            // in order to run the specific test case in the UVM -> we need to use the run_test("testname without extention") //
        end

     // for wave dump //
    initial 
        begin
            // these to following function calls are used to watch the waveforms in simvision //
            $shm_open("wave.shm");
            $shm_probe("ACTMF");
        end

   
    // RTL instatntiation here -> named ascosciation are used //
    // two types of scociation we have 1) position ascociation  2) named Ascociation//
    // in general we could used named ascoiation to avoid conflicts in the connection //
    pp_top #(
                `DATA_WIDTH          ,
                `PP_DEPTH            ,
                `ADDRESS_WIDTH       ,
                `ALMOST_FULL_VALUE   ,
                `ALMOST_EMPTY_VALUE  ,
                `EMPTY_DASRT
            )
    
    DUT    (  
                             .wr_rd_clock       (intf.wr_rd_clock              )  ,
                             .pp_resetn         (intf.pp_resetn                )  ,
                             .enq_req_i         (intf.enq_req_i                )  ,
                             .wr_data_i         (intf.wr_data_i                )  ,
                             .in_sop_i          (intf.in_sop_i                 )  ,
                             .in_eop_i          (intf.in_eop_i                 )  ,
                             .deq_req_i         (intf.deq_req_i                )  ,
                             .packet_len        (intf.packet_len               )  ,
                             .pp_type           (intf.pp_type                  )  ,
                             .pp_prior          (intf.pp_prior                 )  ,
                             .pp_empty          (intf.pp_empty                 )  ,
                             .packet_drop       (intf.packet_drop              )  ,
                             .pp_rd_data        (intf.pp_rd_data               )  ,
                             .pp_out_sop        (intf.pp_out_sop               )  ,
                             .pp_out_eop        (intf.pp_out_eop               )  ,
                             .pp_full           (intf.pp_full                  )  ,
                             .pp_overflow       (intf.pp_overflow              )  ,
                             .pp_underflow      (intf.pp_underflow             )  ,
                             .pp_afull          (intf.pp_afull                 )  ,
                             .pp_aempty         (intf.pp_aempty                )  
                             

                        );

     

endmodule
