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

* Creation Date : 11-10-2023

* Last Modified : Fri 08 Dec 2023 04:45:15 PM IST

* Created By :                      Mohan

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/



// timescale -> time unit - 1ns and -> time precision is - 1ps //

// Tb top module //
module mem_cntrl_tb_top;
    
    // UVM Package //
    import              uvm_pkg::*;
    `include"uvm_macros.svh"

    // TB Package  //
    import  mem_cntrl_pkg::*;



    logic   zmc_top_clk             =   0;
    
    //for clock generation calculations //
    real    timeperiod      =       $urandom_range(10,20); // 10 ns -> 100 Mhz
    real    dutycycle       =       $urandom_range(40,60);
    real    on_time         =       (timeperiod*dutycycle)/100;
    real    off_time        =       timeperiod - on_time; 
    
    //clock generation block//
    initial 
        begin
            // initially clk is 0 //
            zmc_top_clk     =   0;
            forever 
            begin
                    #off_time   zmc_top_clk     =   1;     // since initailly clock is 0 we need to wait off time period and then needs to make clock as 1 
                    #on_time    zmc_top_clk     =   0;     // since just before this clk is 1 we need to wait for on time period and then again  wait for off_timeperiod -> forever loop reapeats and we will get clock with required duty cycle and freqquency

            end
        end
    
    // Interface instance //
    mem_cntrl_interface_tb  intf(zmc_top_clk);
    
    // Interface set in config Tb in the top module only and -> run test //
    initial 
    begin 
            // syntax -> uvm_config_db
            //      #(vitual interface_tb)     ---->   #(Type of value we are setting in config DB here its intf which is a type of ratelimiter_interface)
            //      ::                                  ---->   Scope resolution operator to access the uvm_config_db class set method from outside of this class
            //      set()                               ---->   it is method inside uvm-config_db class having 4 parameters 
            //      first parameter -> uvm_root()::get  ---->   this parameter is saying from which starting point our type specific information can be visble so that we can retrieve the same type specific information from the DB using get method
            //      2nd parameter "*"                   ---->   this is wild card entry stating that which pointthe data set in config db visible (or) to whoom / who are all can be able to access -> in this case * indicating from root node all components can have access to retrive the data inside th config db which are setting in the config db that is here we rae setting interface -> intf of type ratelimiter_inyterface -> so all the conponents can have a access to get the interface using get
            //      3 rd parameter                      ---->   
            uvm_config_db#(virtual mem_cntrl_interface_tb)::set(uvm_root::get(),"*","virtual_interface",intf);

	        run_test();     // -> testcase execution starting point - this is a task, coded inside UVM library

                            // in order to run the specific test case in the UVM -> we need to use the run_test("testname without extention") //
        end

     // for wave dump //
    initial 
        begin
            // these to following function calls are used to watch the waveforms in simvision //
            $shm_open("wave.shm");
            $shm_probe("ACTMF");
        end

   

    //assign intf.axi_rd_en      = DUT.DMA_top_inst.DMA_FSM_ctrl_inst.axi_rd_en;  

    // RTL instatntiation here -> named ascosciation are used //
    // two types of scociation we have 1) position ascociation  2) named Ascociation//
    // in general we could used named ascoiation to avoid conflicts in the connection //
    zmc_top #(
                `GLOBAL_RESET       ,
                `DATA_WIDTH         ,
                `ADDR_WIDTH         ,
                `DEPTH              ,
                `PARITY_BITS        ,
                `MEMORY_DATA_WIDTH  ,
                `REG_ADDR_WIDTH    
    
             )
    
    DUT    (  
                             .zmc_top_clk                 (intf.zmc_top_clk              )  ,
                             .zmc_top_rstn                (intf.zmc_top_rstn            )  ,
                             .zmc_top_sw_rstn             (intf.zmc_top_sw_rstn         )  ,
                             .zmc_top_mem_rstn            (intf.zmc_top_mem_rstn        )  ,
                             .zmc_top_addr_bus            (intf.zmc_top_addr_bus        )  ,
                             .zmc_top_wr_strobe           (intf.zmc_top_wr_strobe       )  ,
                             .zmc_top_rd_strobe           (intf.zmc_top_rd_strobe       )  ,
                             .zmc_top_wr_en               (intf.zmc_top_wr_en           )  ,
                             .zmc_top_write_data_bus      (intf.zmc_top_write_data_bus  )  ,
                             .zmc_top_rd_en               (intf.zmc_top_rd_en           )  ,
                             .zmc_top_data_out            (intf.zmc_top_data_out        )  ,
                             .ECC_interrupt               (intf.ECC_interrupt           )  ,
                             .o_ECC_STAUS_REG             (intf.o_ECC_STAUS_REG         )  ,
                             .MEM_rst_ACK                 (intf.MEM_rst_ACK             )  ,
                             .i_psel                      (intf.i_psel                  )  ,
                             .i_penable                   (intf.i_penable               )  ,
                             .i_pwrite                    (intf.i_pwrite                )  ,
                             .i_pwdata                    (intf.i_pwdata                )  ,
                             .i_paddr                     (intf.i_paddr                 )  ,
                             .i_pstrb                     (intf.i_pstrb                 )  ,
                             .i_ECC_STAUS_REG_clear       (intf.i_ECC_STAUS_REG_clear   )  

                        );


    assign DUT.single_port_ram_inst.int_ram[0]    = intf.sram_int_mem[0];
    assign DUT.single_port_ram_inst.int_ram[1]    = intf.sram_int_mem[1]  ;
    assign DUT.single_port_ram_inst.int_ram[2]    = intf.sram_int_mem[2]  ;
    assign DUT.single_port_ram_inst.int_ram[3]    = intf.sram_int_mem[3]  ;
    assign DUT.single_port_ram_inst.int_ram[4]    = intf.sram_int_mem[4]  ;
    assign DUT.single_port_ram_inst.int_ram[5]    = intf.sram_int_mem[5]  ;
    assign DUT.single_port_ram_inst.int_ram[6]    = intf.sram_int_mem[6]  ;
    assign DUT.single_port_ram_inst.int_ram[7]    = intf.sram_int_mem[7]  ;
    assign DUT.single_port_ram_inst.int_ram[8]    = intf.sram_int_mem[8]  ;
    assign DUT.single_port_ram_inst.int_ram[9]    = intf.sram_int_mem[9]  ;
    assign DUT.single_port_ram_inst.int_ram[10]   = intf.sram_int_mem[10] ;
    assign DUT.single_port_ram_inst.int_ram[11]   = intf.sram_int_mem[11] ;
    assign DUT.single_port_ram_inst.int_ram[12]   = intf.sram_int_mem[12] ;
    assign DUT.single_port_ram_inst.int_ram[13]   = intf.sram_int_mem[13] ;
    assign DUT.single_port_ram_inst.int_ram[14]   = intf.sram_int_mem[14] ;
    assign DUT.single_port_ram_inst.int_ram[15]   = intf.sram_int_mem[15] ;
    assign DUT.single_port_ram_inst.int_ram[16]   = intf.sram_int_mem[16] ;
    assign DUT.single_port_ram_inst.int_ram[17]   = intf.sram_int_mem[17] ;
    assign DUT.single_port_ram_inst.int_ram[18]   = intf.sram_int_mem[18] ;
    assign DUT.single_port_ram_inst.int_ram[19]   = intf.sram_int_mem[19] ;
    assign DUT.single_port_ram_inst.int_ram[20]   = intf.sram_int_mem[20] ;
    assign DUT.single_port_ram_inst.int_ram[21]   = intf.sram_int_mem[21] ;
    assign DUT.single_port_ram_inst.int_ram[22]   = intf.sram_int_mem[22] ;
    assign DUT.single_port_ram_inst.int_ram[23]   = intf.sram_int_mem[23] ;
    assign DUT.single_port_ram_inst.int_ram[24]   = intf.sram_int_mem[24] ;
    assign DUT.single_port_ram_inst.int_ram[25]   = intf.sram_int_mem[25] ;
    assign DUT.single_port_ram_inst.int_ram[26]   = intf.sram_int_mem[26] ;
    assign DUT.single_port_ram_inst.int_ram[27]   = intf.sram_int_mem[27] ;
    assign DUT.single_port_ram_inst.int_ram[28]   = intf.sram_int_mem[28] ;
    assign DUT.single_port_ram_inst.int_ram[29]   = intf.sram_int_mem[29] ;
    assign DUT.single_port_ram_inst.int_ram[30]   = intf.sram_int_mem[30] ;
    assign DUT.single_port_ram_inst.int_ram[31]   = intf.sram_int_mem[31];
    
    assign intf.DUT_sampled_sram_int_mem[0]             = DUT.single_port_ram_inst.int_ram[0];
    assign intf.DUT_sampled_sram_int_mem[1]             = DUT.single_port_ram_inst.int_ram[1]  ;
    assign intf.DUT_sampled_sram_int_mem[2]             = DUT.single_port_ram_inst.int_ram[2]  ;
    assign intf.DUT_sampled_sram_int_mem[3]             = DUT.single_port_ram_inst.int_ram[3]  ;
    assign intf.DUT_sampled_sram_int_mem[4]             = DUT.single_port_ram_inst.int_ram[4]  ;
    assign intf.DUT_sampled_sram_int_mem[5]             = DUT.single_port_ram_inst.int_ram[5]  ;
    assign intf.DUT_sampled_sram_int_mem[6]             = DUT.single_port_ram_inst.int_ram[6]  ;
    assign intf.DUT_sampled_sram_int_mem[7]             = DUT.single_port_ram_inst.int_ram[7]  ;
    assign intf.DUT_sampled_sram_int_mem[8]             = DUT.single_port_ram_inst.int_ram[8]  ;
    assign intf.DUT_sampled_sram_int_mem[9]             = DUT.single_port_ram_inst.int_ram[9]  ;
    assign intf.DUT_sampled_sram_int_mem[10]            = DUT.single_port_ram_inst.int_ram[10] ;
    assign intf.DUT_sampled_sram_int_mem[11]            = DUT.single_port_ram_inst.int_ram[11] ;
    assign intf.DUT_sampled_sram_int_mem[12]            = DUT.single_port_ram_inst.int_ram[12] ;
    assign intf.DUT_sampled_sram_int_mem[13]            = DUT.single_port_ram_inst.int_ram[13] ;
    assign intf.DUT_sampled_sram_int_mem[14]            = DUT.single_port_ram_inst.int_ram[14] ;
    assign intf.DUT_sampled_sram_int_mem[15]            = DUT.single_port_ram_inst.int_ram[15] ;
    assign intf.DUT_sampled_sram_int_mem[16]            = DUT.single_port_ram_inst.int_ram[16] ;
    assign intf.DUT_sampled_sram_int_mem[17]            = DUT.single_port_ram_inst.int_ram[17] ;
    assign intf.DUT_sampled_sram_int_mem[18]            = DUT.single_port_ram_inst.int_ram[18] ;
    assign intf.DUT_sampled_sram_int_mem[19]            = DUT.single_port_ram_inst.int_ram[19] ;
    assign intf.DUT_sampled_sram_int_mem[20]            = DUT.single_port_ram_inst.int_ram[20] ;
    assign intf.DUT_sampled_sram_int_mem[21]            = DUT.single_port_ram_inst.int_ram[21] ;
    assign intf.DUT_sampled_sram_int_mem[22]            = DUT.single_port_ram_inst.int_ram[22] ;
    assign intf.DUT_sampled_sram_int_mem[23]            = DUT.single_port_ram_inst.int_ram[23] ;
    assign intf.DUT_sampled_sram_int_mem[24]            = DUT.single_port_ram_inst.int_ram[24] ;
    assign intf.DUT_sampled_sram_int_mem[25]            = DUT.single_port_ram_inst.int_ram[25] ;
    assign intf.DUT_sampled_sram_int_mem[26]            = DUT.single_port_ram_inst.int_ram[26] ;
    assign intf.DUT_sampled_sram_int_mem[27]            = DUT.single_port_ram_inst.int_ram[27] ;
    assign intf.DUT_sampled_sram_int_mem[28]            = DUT.single_port_ram_inst.int_ram[28] ;
    assign intf.DUT_sampled_sram_int_mem[29]            = DUT.single_port_ram_inst.int_ram[29] ;
    assign intf.DUT_sampled_sram_int_mem[30]            = DUT.single_port_ram_inst.int_ram[30] ;
    assign intf.DUT_sampled_sram_int_mem[31]            = DUT.single_port_ram_inst.int_ram[31];

//Control and status registers
    assign intf.ecc_status_reg     = DUT.mem_ctrl_inst.CSR_registers_inst.o_ECC_STAUS_REG_ECC_STATUS[31:0]     ;
    assign intf.ecc_on_off_reg     = DUT.mem_ctrl_inst.CSR_registers_inst.o_ECC_ONOFF_REG_ECC_ONOFF_REG[31:0]  ;
    assign intf.ecc_en_irq_reg     = DUT.mem_ctrl_inst.CSR_registers_inst.o_ECC_EN_IRQ_REG_ECC_EN_IRQ_REG[31:0];

    
    initial 
    begin
        foreach(intf.sram_int_mem[i])
        begin
            intf.sram_int_mem[i]='h0;
        end
    end

//Parity bits
    assign intf.parity_in    = DUT.mem_ctrl_inst.ECC_encoding_inst.parity_out_w[6:1];

//
//   gp_dma_assertions_tb GP_DMA_assertion_binding (
//               .GP_DMA_clk          (intf.GP_DMA_clk       )            
//                                                 
//               ,.GP_DMA_rstn         (intf.GP_DMA_rstn      )
//               ,.GP_DMA_sw_rstn      (intf.GP_DMA_sw_rstn   )
//               
//               ,.GP_DMA_en           (intf.GP_DMA_en        )
//               
//               
//               ,.GP_DMA_reg_en       (intf.GP_DMA_reg_en    )
//               ,.GP_DMA_wr_addr      (intf.GP_DMA_wr_addr   )
//               ,.GP_DMA_wr_data      (intf.GP_DMA_wr_data   )
//               
//               
//               ,.GP_DMA_status       (intf.GP_DMA_status    )
//               
//               ,.GP_DMA_wr_en_o      (intf.GP_DMA_wr_en_o   )
//               ,.GP_DMA_wr_addr_o    (intf.GP_DMA_wr_addr_o )
//               ,.GP_DMA_wr_data_o    (intf.GP_DMA_wr_data_o )
//               
//               ,.GP_DMA_rd_en_o      (intf.GP_DMA_rd_en_o   )
//               ,.GP_DMA_rd_addr_o    (intf.GP_DMA_rd_addr_o )
//               ,.GP_DMA_rd_data_i    (intf.GP_DMA_rd_data_i )
//
//               ,.axi_rd_en           (intf.axi_rd_en        )
//               ,.axi_rd_addr         (intf.axi_rd_addr      )
//               ,.axi_wr_en           (intf.axi_wr_en        )
//               ,.axi_wr_addr         (intf.axi_wr_addr      )
//               ,.axi_wr_data         (intf.axi_wr_data      )
//               ,.buffer_wr_en        (intf.buffer_wr_en     )
//               ,.buffer_wr_data      (intf.buffer_wr_data   )
//               ,.buffer_rd_en        (intf.buffer_rd_en     )
//               ,.csr_reg_en          (intf.csr_reg_en       )
//               ,.csr_status_reg      (intf.csr_status_reg   )
//               ,.csr_reg_addr        (intf.csr_reg_addr     )
//               
//               ,.rd_data_out         (intf.rd_data_out      )
//               ,.fifo_full           (intf.fifo_full        )
//               ,.fifo_empty          (intf.fifo_empty       )
//               ,.overflow            (intf.overflow         )
//               ,.underflow           (intf.underflow        )
//               
//               ,.start_reg           (intf.start_reg        )
//               ,.stop_reg            (intf.stop_reg         )
//               ,.source_addr_reg     (intf.source_addr_reg  )
//               ,.dest_addr_reg       (intf.dest_addr_reg    )
//               ,.status_reg          (intf.status_reg       )
//               
//               ,.M_AW_write_addr     (intf.M_AW_write_addr  )
//               ,.M_AW_valid_addr_o   (intf.M_AW_valid_addr_o)
//               ,.M_W_write_data      (intf.M_W_write_data   )
//               ,.M_W_data_valid_o    (intf.M_W_data_valid_o )
//               ,.M_W_axi_done        (intf.M_W_axi_done     )
//               ,.M_B_valid_o         (intf.M_B_valid_o      )
//               ,.M_B_resp_o          (intf.M_B_resp_o       )
//               ,.M_AR_read_addr      (intf.M_AR_read_addr   )
//               ,.M_AR_valid_addr_o   (intf.M_AR_valid_addr_o)
//               ,.M_R_ready_o         (intf.M_R_ready_o      )
//               ,.M_rd_data_o         (intf.M_rd_data_o      )
//               
//               ,.S_AW_ready_o        (intf.S_AW_ready_o     )
//               ,.S_W_ready_o         (intf.S_W_ready_o      )
//               ,.S_wr_en_o           (intf.S_wr_en_o        )
//               ,.S_B_ready_o         (intf.S_B_ready_o      )
//               ,.S_B_resp_o          (intf.S_B_resp_o       )
//               ,.S_AR_ready_o        (intf.S_AR_ready_o     )
//               ,.S_R_data_o          (intf.S_R_data_o       )
//               ,.S_R_resp_o          (intf.S_R_resp_o       )
//               ,.S_R_rd_en_o         (intf.S_R_rd_en_o      )
//               ,.S_R_valid_o         (intf.S_R_valid_o      )
//               ,.S_wr_addr_o         (intf.S_wr_addr_o      )
//               ,.S_wr_data_o         (intf.S_wr_data_o      )
//               ,.S_rd_addr_o         (intf.S_rd_addr_o      )
//
//   ); 

endmodule
