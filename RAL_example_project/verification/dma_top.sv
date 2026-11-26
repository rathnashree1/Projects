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
* File Name : dma_top.sv

* Purpose :

* Creation Date : 03-07-2023

* Last Modified : Fri 03 Nov 2023 09:26:19 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/


//-------------------------------------------------------------------------
//				www.verificationguide.com   testbench.sv
//-------------------------------------------------------------------------
//---------------------------------------------------------------

module tbench_top;

    import uvm_pkg::*;
    import tue_pkg::*;
    import dma_package::*;
     
    `include "uvm_macros.svh"
    
  //---------------------------------------
  //clock and reset signal declaration
  //---------------------------------------
  bit clk;
  //bit reset;
  
  //---------------------------------------
  //clock generation
  //---------------------------------------
  always #5 clk = ~clk;
  
  //---------------------------------------
  //reset Generation
  //---------------------------------------
 /* initial begin
    reset = 1;
    #10 reset =0;
  end*/
  
  //---------------------------------------
  //interface instance
  //---------------------------------------
  dma_if intf(clk);
  
  //---------------------------------------
  //DUT instance
  //---------------------------------------
  DMA DUT (
  //apb interface signals
    .i_clk     (intf.clk    ),
    .i_rst_n     (intf.reset  ),
    .i_psel    (intf.psel   ),
    .i_paddr   (intf.paddr  ),
    .i_penable (intf.penable),
    .i_pstrb   (intf.pstrb  ),
    .i_pprot   (intf.pprot  ),
    .o_pready  (intf.pready ),
    .i_pwdata  (intf.pwdata ),
    .o_prdata    (intf.prdata ),
    .o_pslverr   (intf.pslverr),
    .o_register_0_status (intf.o_register)

   );
  
  //---------------------------------------
  //passing the interface handle to lower heirarchy using set method 
  //and enabling the wave dump
  //---------------------------------------
  initial begin 
    uvm_config_db#(virtual dma_if)::set(uvm_root::get(),"*","vif",intf);
    //enable wave dump
    $shm_open("wave.shm");
    $shm_probe("ACTMF");
  end
  
  //---------------------------------------
  //calling test
  //---------------------------------------
  initial begin 
    run_test("");
  end
  
endmodule
