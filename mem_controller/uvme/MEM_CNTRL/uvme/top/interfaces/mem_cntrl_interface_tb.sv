//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////Copyright © 2022 Vivartan Technologies.; All rights reserved////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//                                                                                                              //
//All works published under Zilla_Gen_0 by Vivartan Technologies is copyrighted by the Association and ownership// 
//of all right; title and interest in and to the works remains with Vivartan Technologies. No works or documents//
//published under Zilla_Gen_0 by Vivartan Technologies may be reproduced;transmitted or copied without the expre//
//-ss written permission of Vivartan Technologies will be considered as a violations of Copyright Act and it may//
//lead to legal action.                                                                                         //
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/*////////////////////////////////////////////////////////////////////////////////////////////////////////////////
* File Name ; interface_tb.sv

* Purpose ;                         interface for GP DMA 

* Creation Date ; 11-10-2023

* Last Modified ; Tue 18 Apr 2023 10;45:07 PM IST

* Created By ;                      Mohan 

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

// interface declaration //
interface mem_cntrl_interface_tb(input logic zmc_top_clk);

                 logic                        zmc_top_rstn                             ;
                 logic                        zmc_top_sw_rstn                          ;
                 logic                        zmc_top_mem_rstn                         ;
                 logic   [`ADDR_WIDTH-1:0]    zmc_top_addr_bus                         ;     
                 logic   [3:0]                zmc_top_wr_strobe                        ;   
                 logic   [3:0]                zmc_top_rd_strobe                        ;   
                 logic                        zmc_top_wr_en                            ; 
                 logic   [`DATA_WIDTH-1:0]    zmc_top_write_data_bus                   ;
                 logic                        zmc_top_rd_en                            ;  
                 logic   [`DATA_WIDTH-1:0]    zmc_top_data_out                         ;
                 logic                        ECC_interrupt                            ;
                 logic   [`DATA_WIDTH-1:0]    o_ECC_STAUS_REG                          ;
                 logic                        MEM_rst_ACK                              ;
//  REGISTERS SIGNALS                                                                  
                 logic                        i_psel                                   ;
                 logic                        i_penable                                ;
                 logic                        i_pwrite                                 ;
                 logic [`DATA_WIDTH-1:0]      i_pwdata                                 ;
                 logic [`REG_ADDR_WIDTH-1:0]  i_paddr                                  ;
                 logic [3:0]                  i_pstrb                                  ;
                 logic                        i_ECC_STAUS_REG_clear                    ;

//Control registers
                 logic [`DATA_WIDTH-1:0]      ecc_status_reg                           ;
                 logic [`DATA_WIDTH-1:0]      ecc_on_off_reg                           ;
                 logic [`DATA_WIDTH-1:0]      ecc_en_irq_reg                           ;

//Parity signals
                 logic [`PARITY_BITS:0]       parity_in                                ;


                 logic  [`MEMORY_DATA_WIDTH-1:0]   sram_int_mem  [0:`DATA_WIDTH-1]     ;
                 logic  [`MEMORY_DATA_WIDTH-1:0]   DUT_sampled_sram_int_mem  [0:`DATA_WIDTH-1]     ;
                

    clocking cb @ (posedge zmc_top_clk);
    default input #0 output #0;
      input                        zmc_top_rstn                             ;
      input                        zmc_top_sw_rstn                          ;
      input                        zmc_top_mem_rstn                         ;
      input    zmc_top_addr_bus                         ;     
      input    zmc_top_wr_strobe                        ;   
      input    zmc_top_rd_strobe                        ;   
      input    zmc_top_wr_en                            ; 
      input    zmc_top_write_data_bus                   ;
      input    zmc_top_rd_en                            ;  
      input    i_psel                                   ;
      input    i_penable                                ;
      input    i_pwrite                                 ;
      input    i_pwdata                                 ;
      input    i_paddr                                  ;
      input    i_pstrb                                  ;
      input    i_ECC_STAUS_REG_clear                    ;
      
      input    zmc_top_data_out                         ;
      input    ECC_interrupt                            ;
      input    o_ECC_STAUS_REG                          ;
      input                        MEM_rst_ACK                              ;
    endclocking

endinterface






