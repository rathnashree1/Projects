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
* File Name : seq_item_tb.sv

* Purpose : sequence item implementation 

* Creation Date : 20-11-2023

* Last Modified : Wed 22 Nov 2023 03:00:05 PM IST

* Created By : Rathnasree 

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

class seq_item_tb extends uvm_sequence_item;

              rand    logic                           pp_resetn                     ;
              rand    logic                           enq_req_i                     ;
              rand    logic      [`DATA_WIDTH-1:0]    wr_data_i                     ;
              rand    logic                           in_sop_i                      ;     
              rand    logic                           in_eop_i                      ;   
              rand    logic                           deq_req_i                     ;   
              rand    logic          [4:0]            packet_len                    ; 
              rand    logic          [1:0]            pp_type                       ;
              rand    logic          [1:0]            pp_prior                      ; 
                                                                                             

                      logic                           pp_empty                      ;
                      logic                           packet_drop                   ;
                      logic      [`DATA_WIDTH-1:0]    pp_rd_data                    ;
                      logic                           pp_out_sop                    ;
                      logic                           pp_out_eop                    ;
                      logic                           pp_full                       ;
                      logic                           pp_overflow                   ;
                      logic                           pp_underflow                  ;
                      logic                           pp_afull                      ;
                      logic                           pp_aempty                     ;





    //-----------parameterized constructor------------ //
    function new(string name ="seq_item_tb");
        super.new(name);
    endfunction 


    //----------factory registration for object -> seq-item_tb----------//
    `uvm_object_utils_begin(seq_item_tb)
    `uvm_field_int(  pp_resetn      ,UVM_ALL_ON)
    `uvm_field_int(  enq_req_i      ,UVM_ALL_ON)
    `uvm_field_int(  wr_data_i      ,UVM_ALL_ON)
    `uvm_field_int(  in_sop_i       ,UVM_ALL_ON)
    `uvm_field_int(  in_eop_i       ,UVM_ALL_ON)
    `uvm_field_int(  deq_req_i      ,UVM_ALL_ON)
    `uvm_field_int(  packet_len     ,UVM_ALL_ON)
    `uvm_field_int(  pp_type        ,UVM_ALL_ON)
    `uvm_field_int(  pp_prior       ,UVM_ALL_ON)
    `uvm_field_int(  pp_empty       ,UVM_ALL_ON)
    `uvm_field_int(  packet_drop    ,UVM_ALL_ON)
    `uvm_field_int(  pp_rd_data     ,UVM_ALL_ON)
    `uvm_field_int(  pp_out_sop     ,UVM_ALL_ON)
    `uvm_field_int(  pp_out_eop     ,UVM_ALL_ON)
    `uvm_field_int(  pp_full        ,UVM_ALL_ON)
    `uvm_field_int(  pp_overflow    ,UVM_ALL_ON)
    `uvm_field_int(  pp_underflow   ,UVM_ALL_ON)
    `uvm_field_int(  pp_afull       ,UVM_ALL_ON)
    `uvm_field_int(  pp_aempty      ,UVM_ALL_ON)
    `uvm_object_utils_end

endclass
