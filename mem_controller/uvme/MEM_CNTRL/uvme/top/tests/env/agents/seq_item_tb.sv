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
* File Name :                       seq_item_tb.sv

* Purpose :                         sequence item implementation 

* Creation Date : 18-04-2023

* Last Modified : Wed 13 Dec 2023 12:22:39 PM IST

* Created By :                      Mohan  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

class seq_item_tb extends uvm_sequence_item;

              rand    logic                        zmc_top_rstn                             ;
              rand    logic                        zmc_top_sw_rstn                          ;
              rand    logic                        zmc_top_mem_rstn                         ;
              rand    logic   [`ADDR_WIDTH-1:0]    zmc_top_addr_bus                         ;     
              rand    logic   [3:0]                zmc_top_wr_strobe                        ;   
              rand    logic   [3:0]                zmc_top_rd_strobe                        ;   
              rand    logic                        zmc_top_wr_en                            ; 
              rand    logic   [`DATA_WIDTH-1:0]    zmc_top_write_data_bus                   ;
              rand    logic                        zmc_top_rd_en                            ; 
                                                                                             
//  REGISTERS SIGNALS                                                                        
              rand    logic                        i_psel                                   ;
              rand    logic                        i_penable                                ;
              rand    logic                        i_pwrite                                 ;
              rand    logic [`DATA_WIDTH-1:0]      i_pwdata                                 ;
              rand    logic [`REG_ADDR_WIDTH-1:0]  i_paddr                                  ;
              rand    logic [3:0]                  i_pstrb                                  ;
              rand    logic                        i_ECC_STAUS_REG_clear                    ;

//OUTPUT SIGNALS
                      logic   [`DATA_WIDTH-1:0]   zmc_top_data_out                         ;
                      logic                       ECC_interrupt                            ;
                      logic   [`DATA_WIDTH-1:0]   o_ECC_STAUS_REG                          ;
                      logic                       MEM_rst_ACK                              ;

//CONTROL REGISTERS
                      logic [`DATA_WIDTH-1:0]      ecc_status_reg                           ;
                      logic [`DATA_WIDTH-1:0]      ecc_on_off_reg                           ;
                      logic [`DATA_WIDTH-1:0]      ecc_en_irq_reg                           ;

//PARITY BITS
                      logic [`PARITY_BITS:0]       parity_in                                ;

                      logic  [`MEMORY_DATA_WIDTH-1:0]   sram_int_mem  [0:`DATA_WIDTH-1]     ;
                     

    //-----------parameterized constructor------------ //
    function new(string name ="seq_item_tb");
        super.new(name);
    endfunction 


    //----------factory registration for object -> seq-item_tb----------//
    `uvm_object_utils_begin(seq_item_tb)
    `uvm_field_int(  zmc_top_rstn            ,UVM_ALL_ON)
    `uvm_field_int(  zmc_top_sw_rstn         ,UVM_ALL_ON)
    `uvm_field_int(  zmc_top_mem_rstn        ,UVM_ALL_ON)
    `uvm_field_int(  zmc_top_addr_bus        ,UVM_ALL_ON)
    `uvm_field_int(  zmc_top_wr_strobe       ,UVM_ALL_ON)
    `uvm_field_int(  zmc_top_rd_strobe       ,UVM_ALL_ON)
    `uvm_field_int(  zmc_top_wr_en           ,UVM_ALL_ON)
    `uvm_field_int(  zmc_top_write_data_bus  ,UVM_ALL_ON)
    `uvm_field_int(  zmc_top_rd_en           ,UVM_ALL_ON)
    `uvm_field_int(  i_psel                  ,UVM_ALL_ON)
    `uvm_field_int(  i_penable               ,UVM_ALL_ON)
    `uvm_field_int(  i_pwrite                ,UVM_ALL_ON)
    `uvm_field_int(  i_pwdata                ,UVM_ALL_ON)
    `uvm_field_int(  i_paddr                 ,UVM_ALL_ON)
    `uvm_field_int(  i_pstrb                 ,UVM_ALL_ON)
    `uvm_field_int(  i_ECC_STAUS_REG_clear   ,UVM_ALL_ON)
    `uvm_field_int(  zmc_top_data_out        ,UVM_ALL_ON)
    `uvm_field_int(  ECC_interrupt           ,UVM_ALL_ON)
    `uvm_field_int(  o_ECC_STAUS_REG         ,UVM_ALL_ON)
    `uvm_field_int(  MEM_rst_ACK             ,UVM_ALL_ON)
    `uvm_field_int(  ecc_status_reg          ,UVM_ALL_ON)
    `uvm_field_int(  ecc_on_off_reg          ,UVM_ALL_ON)
    `uvm_field_int(  ecc_en_irq_reg          ,UVM_ALL_ON)
    `uvm_field_int(  parity_in               ,UVM_ALL_ON)
    `uvm_object_utils_end

endclass
