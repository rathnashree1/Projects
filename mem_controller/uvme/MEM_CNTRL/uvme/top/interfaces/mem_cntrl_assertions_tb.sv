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

* Creation Date : 02-11-2023

: Last Modified : Fri 03 Nov 2023 04:29:54 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

module gp_dma_assertions_tb(
                GP_DMA_clk                 
                                 
             ,   GP_DMA_rstn      
             ,   GP_DMA_sw_rstn   
                                 
             ,   GP_DMA_en        
                                 
                                 
             ,   GP_DMA_reg_en    
             ,   GP_DMA_wr_addr   
             ,   GP_DMA_wr_data   
                                 
                                 
             ,   GP_DMA_status    
                                 
             ,   GP_DMA_wr_en_o   
             ,   GP_DMA_wr_addr_o 
             ,   GP_DMA_wr_data_o 
                                 
             ,   GP_DMA_rd_en_o   
             ,   GP_DMA_rd_addr_o 
             ,   GP_DMA_rd_data_i 
                                 
                                 
                                 
             ,   axi_rd_en        
             ,   axi_rd_addr      
             ,   axi_wr_en        
             ,   axi_wr_addr      
             ,   axi_wr_data      
             ,   buffer_wr_en     
             ,   buffer_wr_data   
             ,   buffer_rd_en     
             ,   csr_reg_en       
             ,   csr_status_reg   
             ,   csr_reg_addr     
                                 
             ,   rd_data_out      
             ,   fifo_full        
             ,   fifo_empty       
             ,   overflow         
             ,   underflow        
                                 
             ,   start_reg        
             ,   stop_reg         
             ,   source_addr_reg  
             ,   dest_addr_reg    
             ,   status_reg       
                                 
             ,   M_AW_write_addr  
             ,   M_AW_valid_addr_o
             ,   M_W_write_data   
             ,   M_W_data_valid_o 
             ,   M_W_axi_done     
             ,   M_B_valid_o      
             ,   M_B_resp_o       
             ,   M_AR_read_addr   
             ,   M_AR_valid_addr_o
             ,   M_R_ready_o      
             ,   M_rd_data_o      
                                 
             ,   S_AW_ready_o     
             ,   S_W_ready_o      
             ,   S_wr_en_o        
             ,   S_B_ready_o      
             ,   S_B_resp_o       
             ,   S_AR_ready_o     
             ,   S_R_data_o       
             ,   S_R_resp_o       
             ,   S_R_rd_en_o      
             ,   S_R_valid_o      
             ,   S_wr_addr_o      
             ,   S_wr_data_o  
             ,   S_rd_addr_o
            
            );        
    // UVM Package //
    import              uvm_pkg::*;
    `include"uvm_macros.svh"

    input       logic                            GP_DMA_clk       ; 
    
        //inputs
    input       logic                            GP_DMA_rstn       ; 
    input       logic                            GP_DMA_sw_rstn    ; 
    
    input       logic                            GP_DMA_en         ; 
        
        //  DMA contol_registers signals
    input       logic                            GP_DMA_reg_en     ; 
    input       logic  [`REG_ADDR_WIDTH-1:0]     GP_DMA_wr_addr    ; 
    input       logic  [`DATA_WIDTH-1:0]         GP_DMA_wr_data    ; 
    
        // outputs
    input       logic                            GP_DMA_status     ; 
    
    input       logic                            GP_DMA_wr_en_o    ; 
    input       logic  [`ADDR_WIDTH-1:0]         GP_DMA_wr_addr_o  ; 
    input       logic  [`DATA_WIDTH-1:0]         GP_DMA_wr_data_o  ; 
        
    input       logic                            GP_DMA_rd_en_o    ;    
    input       logic  [`ADDR_WIDTH-1:0]         GP_DMA_rd_addr_o  ; 
    input       logic  [`DATA_WIDTH-1:0]         GP_DMA_rd_data_i  ;  // this is also an input
    
        //DMA_FSM Module ouput signals
    
    input    logic                               axi_rd_en               ;   
    input    logic  [`ADDR_WIDTH-1:0]            axi_rd_addr             ;  
    input    logic                               axi_wr_en               ;  
    input    logic  [`ADDR_WIDTH-1:0]            axi_wr_addr             ;    
    input    logic  [`DATA_WIDTH-1:0]            axi_wr_data             ;  
    input    logic                               buffer_wr_en            ;  
    input    logic  [`DATA_WIDTH-1:0]            buffer_wr_data          ;  
    input    logic                               buffer_rd_en            ;  
    input    logic                               csr_reg_en              ;  
    input    logic                               csr_status_reg          ;                 
    input    logic  [`REG_ADDR_WIDTH-1:0]        csr_reg_addr            ;  
       // DMA Buffer  ouput signals
    input    logic       [`DATA_WIDTH-1:0]       rd_data_out             ;        
    input    logic                               fifo_full               ;           //////  to ack wheather fifo is full or not
    input    logic                               fifo_empty              ;        
    input    logic                               overflow                ;            //////  to indicate overflow and overflow condidtion
    input    logic                               underflow               ;       
        // Control Registers ouput signals
    input    logic  [`DATA_WIDTH-1:0]            start_reg               ;        
    input    logic  [`DATA_WIDTH-1:0]            stop_reg                ;        
    input    logic  [`DATA_WIDTH-1:0]            source_addr_reg         ;        
    input    logic  [`DATA_WIDTH-1:0]            dest_addr_reg           ;        
    input    logic                               status_reg               ;   
        // AXI4 lite Master ouput signals
    input    logic    [`ADDR_WIDTH-1:0]          M_AW_write_addr         ;    
    input    logic                               M_AW_valid_addr_o       ; 
    input    logic    [`DATA_WIDTH-1:0]          M_W_write_data          ; 
    input    logic                               M_W_data_valid_o        ; 
    input    logic                               M_W_axi_done            ; 
    input    logic                               M_B_valid_o             ; 
    input    logic                               M_B_resp_o              ; 
    input    logic    [`ADDR_WIDTH-1:0]          M_AR_read_addr          ; 
    input    logic                               M_AR_valid_addr_o       ; 
    input    logic                               M_R_ready_o             ; 
    input    logic    [`DATA_WIDTH-1:0]          M_rd_data_o             ;             
        // AXI4 lite Master ouput signals
    input    logic                               S_AW_ready_o            ; 
    input    logic                               S_W_ready_o             ; 
    input    logic                               S_wr_en_o               ; 
    input    logic                               S_B_ready_o             ; 
    input    logic                               S_B_resp_o              ; 
    input    logic                               S_AR_ready_o            ; 
    input    logic    [`DATA_WIDTH-1:0]          S_R_data_o              ; 
    input    logic                               S_R_resp_o              ; 
    input    logic                               S_R_rd_en_o             ; 
    input    logic                               S_R_valid_o             ; 
    input    logic    [`ADDR_WIDTH-1:0]          S_wr_addr_o             ; 
    input    logic    [`DATA_WIDTH-1:0]          S_wr_data_o             ; 
    input    logic    [`ADDR_WIDTH-1:0]          S_rd_addr_o             ; 






//----------------Reset functionality Assertions - Begin -------------------//


//----------------GP_DMA_wr_en_o------------------//
    property rst_GP_DMA_wr_en_o;
     @(posedge GP_DMA_clk) 
     disable iff(GP_DMA_rstn =='b1 && GP_DMA_sw_rstn == 'b1 )
        GP_DMA_rstn =='b0 || GP_DMA_sw_rstn =='b0 |-> GP_DMA_wr_en_o=='b0 
     ;
    endproperty
    
   RST_WR_EN: assert property (rst_GP_DMA_wr_en_o)   
        //`uvm_info("GP_DMA_ASSERTIONS",$sformatf("inside GP_DMA_ASSERTIONS PASSED"),UVM_LOW)
    else
        begin
        `uvm_error("GP_DMA_ASSERTIONS-GP_DMA_wr_en_o",$sformatf("[FAIL-Assersion] GP_DMA_ASSERTIONS-GP_DMA_wr_en_o Failed"))
        end
//------------------------------------------------//



//---------------------GP_DMA_wr_addr_o---------------------------//
    property rst_GP_DMA_wr_addr_o;
     @(posedge GP_DMA_clk) 
     disable iff(GP_DMA_rstn =='b1 && GP_DMA_sw_rstn == 'b1 )
        GP_DMA_rstn =='b0 || GP_DMA_sw_rstn =='b0 |-> GP_DMA_wr_addr_o=='b0 
     ;
    endproperty
    
    assert property (rst_GP_DMA_wr_addr_o)   
        //`uvm_info("GP_DMA_ASSERTIONS",$sformatf("inside GP_DMA_ASSERTIONS PASSED"),UVM_LOW)
    else
        begin
        `uvm_error("GP_DMA_ASSERTIONS-GP_DMA_wr_addr_o",$sformatf("[FAIL-Assersion] GP_DMA_ASSERTIONS-GP_DMA_wr_addr_o Failed"))
        end

//------------------------------------------------//



//--------------------GP_DMA_wr_data_o----------------------------//
    property rst_GP_DMA_wr_data_o;
     @(posedge GP_DMA_clk) 
     disable iff(GP_DMA_rstn =='b1 && GP_DMA_sw_rstn == 'b1 )
        GP_DMA_rstn =='b0 || GP_DMA_sw_rstn =='b0 |-> GP_DMA_wr_data_o=='b0 
     ;
    endproperty
    
    assert property (rst_GP_DMA_wr_data_o)   
        //`uvm_info("GP_DMA_ASSERTIONS",$sformatf("inside GP_DMA_ASSERTIONS PASSED"),UVM_LOW)
    else
        begin
        `uvm_error("GP_DMA_ASSERTIONS-GP_DMA_wr_data_o",$sformatf("[FAIL-Assersion] GP_DMA_ASSERTIONS-GP_DMA_wr_data_o Failed"))
        end
//------------------------------------------------//



//--------------------GP_DMA_rd_en_o----------------------------//
    property rst_GP_DMA_rd_en_o;
     @(posedge GP_DMA_clk) 
     disable iff(GP_DMA_rstn =='b1 && GP_DMA_sw_rstn == 'b1 )
        GP_DMA_rstn =='b0 || GP_DMA_sw_rstn =='b0 
        |-> GP_DMA_rd_en_o=='b0 
     ;
    endproperty
    
    assert property (rst_GP_DMA_rd_en_o)   
        //`uvm_info("GP_DMA_ASSERTIONS",$sformatf("inside GP_DMA_ASSERTIONS PASSED"),UVM_LOW)
    else
        begin
        `uvm_error("GP_DMA_ASSERTIONS-GP_DMA_rd_en_o",$sformatf("[FAIL-Assersion] GP_DMA_ASSERTIONS-GP_DMA_rd_en_o Failed"))
        end
//------------------------------------------------//



//--------------------GP_DMA_rd_addr_o----------------------------//
    property rst_gp_dma_rd_addr_o;
     @(posedge GP_DMA_clk) 
     disable iff(GP_DMA_rstn =='b1 && GP_DMA_sw_rstn == 'b1 )
        GP_DMA_rstn =='b0 || GP_DMA_sw_rstn =='b0        |-> GP_DMA_rd_addr_o=='b0 
     ;
    endproperty
    
    assert property (rst_gp_dma_rd_addr_o)   
        //`uvm_info("GP_DMA_ASSERTIONS",$sformatf("inside GP_DMA_ASSERTIONS PASSED"),UVM_LOW)
    else
        begin
        `uvm_error("GP_DMA_ASSERTIONS-GP_DMA_rd_addr_o",$sformatf("[FAIL-Assersion] GP_DMA_ASSERTIONS-GP_DMA_rd_addr_o Failed"))
        end
//------------------------------------------------//



//------------------------------------------------//

//------------------------------------------------//



//------------------------------------------------//

//------------------------------------------------//



//------------------------------------------------//

//------------------------------------------------//



//------------------------------------------------//

//------------------------------------------------//



//------------------------------------------------//

//------------------------------------------------//



//------------------------------------------------//

//------------------------------------------------//



//------------------------------------------------//

//------------------------------------------------//



//------------------------------------------------//

//------------------------------------------------//











//----------------Reset functionality Assertions - end -------------------//





//----------------controll register write checks begin -------------------------------------------//


//------------------------start_register-------------------------------------//
    property rst_start_register_write_check;
     @(posedge GP_DMA_clk) 
     disable iff(GP_DMA_rstn =='b0 || GP_DMA_sw_rstn == 'b0 )
        GP_DMA_rstn =='b1 
        && GP_DMA_sw_rstn =='b1 
        && GP_DMA_reg_en==1'b1 
        && GP_DMA_wr_addr==3'b000 
        
        |=>

        start_reg  == $past(GP_DMA_wr_data,1) 
 

     ;
    endproperty
    
    assert property (rst_start_register_write_check)   
        //`uvm_info("GP_DMA_ASSERTIONS",$sformatf("inside GP_DMA_ASSERTIONS PASSED"),UVM_LOW)
    else
        begin
        `uvm_error("GP_DMA_ASSERTIONS-rst_start_register_write_check",$sformatf("[FAIL-Assersion] GP_DMA_ASSERTIONS-rst_start_register_write_check Failed"))
        end

//-------------------------------------------------------------//





//------------------------stop_register-------------------------------------//
    property rst_stop_register_write_check;
     @(posedge GP_DMA_clk) 
     disable iff(GP_DMA_rstn =='b0 || GP_DMA_sw_rstn == 'b0 )
        GP_DMA_rstn =='b1 
        && GP_DMA_sw_rstn =='b1 
        && GP_DMA_reg_en==1'b1 
        && GP_DMA_wr_addr==3'b001 
        
        |=>

        stop_reg  == $past(GP_DMA_wr_data,1) 

        ;
    endproperty
    
    assert property (rst_stop_register_write_check)   
        //`uvm_info("GP_DMA_ASSERTIONS",$sformatf("inside GP_DMA_ASSERTIONS PASSED"),UVM_LOW)
    else
        begin
        `uvm_error("GP_DMA_ASSERTIONS-rst_stop_register_write_check",$sformatf("[FAIL-Assersion] GP_DMA_ASSERTIONS-rst_stop_register_write_check Failed"))
        end

//-------------------------------------------------------------//

//------------------------source_address_register-------------------------------------//
    property rst_source_address_register_write_check;
     @(posedge GP_DMA_clk) 
     disable iff(GP_DMA_rstn =='b0 || GP_DMA_sw_rstn == 'b0 )
        GP_DMA_rstn =='b1 
        && GP_DMA_sw_rstn =='b1 
        && GP_DMA_reg_en==1'b1 
        && GP_DMA_wr_addr==3'b010 
        
        |=>

        source_addr_reg  == $past(GP_DMA_wr_data,1) 

        ;
    endproperty
    
    assert property (rst_source_address_register_write_check)   
        //`uvm_info("GP_DMA_ASSERTIONS",$sformatf("inside GP_DMA_ASSERTIONS PASSED"),UVM_LOW)
    else
        begin
        `uvm_error("GP_DMA_ASSERTIONS-rst_source_address_register_write_check",$sformatf("[FAIL-Assersion] GP_DMA_ASSERTIONS-rst_source_address_register_write_check Failed"))
        end

//-------------------------------------------------------------//




//------------------------destinations_address_register-------------------------------------//
    property rst_destinations_address_register_write_check;
     @(posedge GP_DMA_clk) 
     disable iff(GP_DMA_rstn =='b0 || GP_DMA_sw_rstn == 'b0 )
        GP_DMA_rstn =='b1 
        && GP_DMA_sw_rstn =='b1 
        && GP_DMA_reg_en==1'b1 
        && GP_DMA_wr_addr==3'b011 
        
        |=>

        dest_addr_reg  == $past(GP_DMA_wr_data,1) 

        ;
    endproperty
    
    assert property (rst_destinations_address_register_write_check)   
        //`uvm_info("GP_DMA_ASSERTIONS",$sformatf("inside GP_DMA_ASSERTIONS PASSED"),UVM_LOW)
    else
        begin
        `uvm_error("GP_DMA_ASSERTIONS-rst_destinations_address_register_write_check",$sformatf("[FAIL-Assersion] GP_DMA_ASSERTIONS-rst_destinations_address_register_write_check Failed"))
        end
//-------------------------------------------------------------//


//------------------------status_register-------------------------------------//
    property rst_status_register_write_check;
     @(posedge GP_DMA_clk) 
     disable iff(GP_DMA_rstn =='b0 || GP_DMA_sw_rstn == 'b0 )
        GP_DMA_rstn =='b1 
        && GP_DMA_sw_rstn =='b1 
        && GP_DMA_reg_en==1'b1 
        && GP_DMA_wr_addr==3'b100 
        && status_reg  != GP_DMA_wr_data
        |=>
         (start_reg !=   $past(GP_DMA_wr_data,1))
        ;
    endproperty
    
    assert property (rst_status_register_write_check)   
        //`uvm_info("GP_DMA_ASSERTIONS",$sformatf("inside GP_DMA_ASSERTIONS PASSED"),UVM_LOW)
    else
        begin
        `uvm_error("GP_DMA_ASSERTIONS-rst_status_register_write_check",$sformatf("[FAIL-Assersion] GP_DMA_ASSERTIONS-rst_status_register_write_check Failed"))
        end
//-------------------------------------------------------------//






//----------------control register write checks end -------------------------------------------//



//-------------------------------------------------------------//






//-------------------------------------------------------------//
endmodule
