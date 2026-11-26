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
* File Name :

* Purpose :

* Creation Date : 15-11-2023

* Last Modified : Tue 21 Nov 2023 02:26:17 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/
class coverage_tb extends uvm_subscriber#(seq_item_tb);

    `uvm_component_utils(coverage_tb)

     bit                             cov_zmc_top_rstn           ;
     bit                             cov_zmc_top_sw_rstn        ;
     bit                             cov_zmc_top_mem_rstn       ;
     bit   [`ADDR_WIDTH-1:0]         cov_zmc_top_addr_bus       ;
     bit   [3:0]                     cov_zmc_top_wr_strobe      ;
     bit   [3:0]                     cov_zmc_top_rd_strobe      ;
     bit                             cov_zmc_top_wr_en          ;
     bit   [`DATA_WIDTH-1:0]         cov_zmc_top_write_data_bus ;
     bit                             cov_zmc_top_rd_en          ;
     bit                             cov_i_psel                 ;
     bit                             cov_i_penable              ;
     bit                             cov_i_pwrite               ;
     bit [`DATA_WIDTH-1:0]           cov_i_pwdata               ;
     bit [`REG_ADDR_WIDTH-1:0]       cov_i_paddr                ;
     bit [3:0]                       cov_i_pstrb                ;
     bit                             cov_i_ECC_STAUS_REG_clear  ;
     bit   [`DATA_WIDTH-1:0]         cov_zmc_top_data_out       ;
     bit                             cov_ECC_interrupt          ;
     bit   [`DATA_WIDTH-1:0]         cov_o_ECC_STAUS_REG        ;
     bit                             cov_MEM_rst_ACK            ;
                                           
    covergroup mem_cntrl_cov_grp;
        option.name = "memory-controller-coverage";
        
        RST:    coverpoint cov_zmc_top_rstn 
        {
                bins reset_deasserted = {1};    
                bins reset_asserted = {0};    
        }



    endgroup


    function new (name="coverage_tb",uvm_component parent);
        super.new(name,parent);
        mem_cntrl_cov_grp = new();
    endfunction


    function void write(input seq_item_tb t);
        cov_zmc_top_rstn                  =     t.zmc_top_rstn            ;       
        cov_zmc_top_sw_rstn               =     t.zmc_top_sw_rstn         ;    
        cov_zmc_top_mem_rstn              =     t.zmc_top_mem_rstn        ;    
        cov_zmc_top_addr_bus              =     t.zmc_top_addr_bus        ;    
        cov_zmc_top_wr_strobe             =     t.zmc_top_wr_strobe       ;    
        cov_zmc_top_rd_strobe             =     t.zmc_top_rd_strobe       ;    
        cov_zmc_top_wr_en                 =     t.zmc_top_wr_en           ;    
        cov_zmc_top_write_data_bus        =     t.zmc_top_write_data_bus  ;    
        cov_zmc_top_rd_en                 =     t.zmc_top_rd_en           ;    
        cov_i_psel                        =     t.i_psel                  ;    
        cov_i_penable                     =     t.i_penable               ;    
        cov_i_pwrite                      =     t.i_pwrite                ;    
        cov_i_pwdata                      =     t.i_pwdata                ;    
        cov_i_paddr                       =     t.i_paddr                 ;    
        cov_i_pstrb                       =     t.i_pstrb                 ;    
        cov_i_ECC_STAUS_REG_clear         =     t.i_ECC_STAUS_REG_clear   ;    
        cov_zmc_top_data_out              =     t.zmc_top_data_out        ;     
        cov_ECC_interrupt                 =     t.ECC_interrupt           ;     
        cov_o_ECC_STAUS_REG               =     t.o_ECC_STAUS_REG         ;     
        cov_MEM_rst_ACK                   =     t.MEM_rst_ACK             ;     

        mem_cntrl_cov_grp.sample();
    endfunction 




endclass
