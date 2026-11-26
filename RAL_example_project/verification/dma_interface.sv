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
* File Name : dma_interface.sv

* Purpose :

* Creation Date : 03-07-2023

* Last Modified : Thu 09 Nov 2023 06:26:49 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

//-------------------------------------------------------------------------
//						mem_interface - www.verificationguide.com
//-------------------------------------------------------------------------
parameter WIDTH=32;
interface dma_if(input clk);
  
  //APB Interface signals
  logic              reset;
  logic              psel; 
  logic              penable;
  logic              pwrite;
  logic  [4:0]       paddr;
  logic  [31:0] pwdata;
  logic  [3:0]       pstrb; 
  logic  [2:0]       pprot;
  logic              pready;
  logic  [31:0] prdata;
  logic              pslverr;
  logic              o_register;

  
 /* //---------------------------------------
  //driver clocking block
  //---------------------------------------
  clocking driver_cb @(posedge clk);
    default input #0 output #0;
    output reset;
    output addr;
    output wr_en;
    output valid;
    output wdata;
    input  rdata;  
  endclocking
  
  //---------------------------------------
  //monitor clocking block
  //---------------------------------------
  clocking monitor_cb @(posedge clk);
    default input #0 output #0;
    input reset;
    input addr;
    input wr_en;
    input valid;
    input wdata;
    input rdata;  
  endclocking
  
  //---------------------------------------
  //driver modport
  //---------------------------------------
  modport DRIVER  (clocking driver_cb,input clk,reset);
  
  //---------------------------------------
  //monitor modport  
  //---------------------------------------
  modport MONITOR (clocking monitor_cb,input clk,reset);*/
  
endinterface
