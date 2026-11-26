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
* File Name : driver.sv

* Purpose :

* Creation Date : 03-07-2023

* Last Modified : Fri 03 Nov 2023 09:34:30 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/


//%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
//	dma_driver
//%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

`define DRIV_IF vif.DRIVER.driver_cb

class dma_driver extends uvm_driver #(dma_seq_item);

  //--------------------------------------- 
  // Virtual Interface
  //--------------------------------------- 
  virtual dma_if vif;
  `uvm_component_utils(dma_driver)
    
  //--------------------------------------- 
  // Constructor
  //--------------------------------------- 
  function new (string name, uvm_component parent);
    super.new(name, parent);
    `uvm_info(get_name(),$sformatf("driver"),UVM_MEDIUM)    
  endfunction : new

  //--------------------------------------- 
  // build phase
  //---------------------------------------
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
     if(!uvm_config_db#(virtual dma_if)::get(this, "", "vif", vif))
       `uvm_fatal("NO_VIF",{"virtual interface must be set for: ",get_full_name(),".vif"});
  endfunction: build_phase

  /*task reset_phase(uvm_phase phase);
    
    vif.reset = 1;
    $display("reset phase=%d",vif.reset);
    @(posedge vif.DRIVER.clk);
    vif.reset = 0;
    @(posedge vif.clk);
    `uvm_info(get_name(),$sformatf("reset phase driver"),UVM_MEDIUM)    
  endtask*/
 
  //---------------------------------------  
  // run phase
  //---------------------------------------  
  virtual task run_phase(uvm_phase phase);
    vif.reset = 0;
    vif.pwrite <= 0;
    vif.paddr <= 0;
    vif.pwdata <= 0;
    vif.psel <= 0;
    vif.penable <= 0;
    vif.pstrb <= 0;
    repeat(4)@(posedge vif.clk);
    vif.reset = 1;
    @(posedge vif.clk);
    `uvm_info(get_name(),$sformatf("reset phase driver"),UVM_MEDIUM)
    forever begin
      seq_item_port.get_next_item(req);
      drive(req);
      seq_item_port.item_done();
    end
  endtask : run_phase
  
  //---------------------------------------
  // drive - transaction level to signal level
  // drives the value's from seq_item to interface signals
  //---------------------------------------
  virtual task drive(dma_seq_item req);
       
   @(posedge vif.clk)
    vif.psel <= 1;
        vif.pwrite <= req.pwrite;
        vif.pstrb <= 1111;
    if(req.pwrite) begin           // write operation
       vif.paddr <= req.paddr;
       vif.pwdata <= req.pwdata;
      @(negedge vif.clk);
    end
    else begin                           //read operation
      @(negedge vif.clk);
      req.prdata <= vif.prdata;
    end
    repeat(1)@(posedge vif.clk);
    if(vif.psel==1)begin
            vif.penable <= 1;
            repeat(1)@(posedge vif.clk);
            vif.penable <= 0;
               end
    else begin
            vif.penable <= vif.penable;
    end
    
  endtask : drive
endclass : dma_driver
