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
* File Name : dma_seq_item.sv

* Purpose :

* Creation Date : 03-07-2023

* Last Modified : Fri 03 Nov 2023 09:18:49 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/


/* This File Contains:
1. Sequence item -> dma_seq_item
2. Sequencer -> dma_sequencer
3. Sequences -> Sequences 
4. driver    -> dma_driver */

//%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
//	 1. dma_seq_item - www.verificationguide.com 
//%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
parameter WIDTH=32;
class dma_seq_item extends uvm_sequence_item;
  //---------------------------------------
  //data and control fields
  //---------------------------------------
  rand logic              reset;
  rand logic              psel; 
  rand logic              penable;
  rand logic  [4:0]       paddr;
  rand logic              pwrite;
  rand logic  [WIDTH-1:0] pwdata;
  rand logic  [3:0]       pstrb; 
  rand logic  [2:0]       pprot;
  rand logic              pready;
  rand logic  [WIDTH-1:0] prdata;
  rand logic              pslverr;
  rand logic              o_register;
  
  //---------------------------------------
  //Utility and Field macros
  //---------------------------------------
  `uvm_object_utils_begin(dma_seq_item)
    `uvm_field_int(reset,    UVM_ALL_ON)
    `uvm_field_int(psel,   UVM_ALL_ON)
    `uvm_field_int(penable,   UVM_ALL_ON)
    `uvm_field_int(pwdata,    UVM_ALL_ON)
    `uvm_field_int(pstrb,   UVM_ALL_ON)
    `uvm_field_int(pprot,   UVM_ALL_ON)
    `uvm_field_int(pready,    UVM_ALL_ON)
    `uvm_field_int(prdata,   UVM_ALL_ON)
    `uvm_field_int(pslverr,   UVM_ALL_ON)
  `uvm_object_utils_end
  
  //---------------------------------------
  //Constructor
  //---------------------------------------
  function new(string name = "dma_seq_item");
    super.new(name);
    `uvm_info(get_name(),$sformatf("seq item"),UVM_MEDIUM)    
  endfunction
  
endclass





