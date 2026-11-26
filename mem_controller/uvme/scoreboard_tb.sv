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
* File Name :                       scoreboard_tb.sv

* Purpose :                         scoreboard for PMP

* Creation Date : 29-04-2023

* Last Modified : Mon 30 Oct 2023 09:07:47 PM IST

* Created By :                          Mohan 

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/




`uvm_analysis_imp_decl (_con1)
//`uvm_analysis_imp_decl (_con2)

class scoreboard_tb extends uvm_scoreboard;
  `uvm_component_utils(scoreboard_tb)
  
   uvm_analysis_imp_con1 #(seq_item_tb,scoreboard_tb) sb_port_con1; // con1 is connection 1: any name can be given. this is needed only if there are two analysisi port coming to scoreboard. If only one this extention is nto needed
//  static uvm_analysis_imp_con2 #(seq_item_tb,scoreboard_tb) sb_port_con2;
  int count;

  seq_item_tb mon_seq_q[$];

//defines are there in te gp_dma_define_lib.sv
//`define     DATA_WIDTH         32                                                   
//`define     ADDR_WIDTH         5                                  
//`define     REG_ADDR_WIDTH     3   

    //inputs
       logic                        sb_GP_DMA_rstn       ; 
       logic                        sb_GP_DMA_sw_rstn    ; 
       logic                        sb_GP_DMA_en         ; 
    //  DMA contol_registers signals_
       logic                        sb_GP_DMA_reg_en     ; 
       logic  [`REG_ADDR_WIDTH-1:0] sb_GP_DMA_wr_addr    ; 
       logic  [`DATA_WIDTH-1:0]     sb_GP_DMA_wr_data    ; 
       logic  [`DATA_WIDTH-1:0]     sb_GP_DMA_rd_data_i  ;  // this is also an input
    // outputs
       logic                        sb_GP_DMA_status     ; 
       logic                        sb_GP_DMA_wr_en_o    ; 
       logic  [`ADDR_WIDTH-1:0]     sb_GP_DMA_wr_addr_o  ; 
       logic  [`DATA_WIDTH-1:0]     sb_GP_DMA_wr_data_o  ; 
       logic                        sb_GP_DMA_rd_en_o    ;    
       logic  [`ADDR_WIDTH-1:0]     sb_GP_DMA_rd_addr_o  ; 
    //DMA_FSM Module ouput signals

    logic                           sb_axi_rd_en            ;   
    logic  [`ADDR_WIDTH-1:0]        sb_axi_rd_addr          ;  
    logic                           sb_axi_wr_en            ;  
    logic  [`ADDR_WIDTH-1:0]        sb_axi_wr_addr          ;    
    logic  [`DATA_WIDTH-1:0]        sb_axi_wr_data          ;  
    logic                           sb_buffer_wr_en         ;  
    logic  [`DATA_WIDTH-1:0]        sb_buffer_wr_data       ;  
    logic                           sb_buffer_rd_en         ;  
    logic                           sb_csr_reg_en           ;  
    logic                           sb_csr_status_reg       ;                 
    logic  [`REG_ADDR_WIDTH-1:0]    sb_csr_reg_addr         ;  
   
// DMA Buffer  ouput signals
    logic       [`DATA_WIDTH-1:0]   sb_rd_data_out         ;        
    logic                           sb_fifo_full           ;           //////  to ack wheather fifo is full or not
    logic                           sb_fifo_empty          ;        
    logic                           sb_overflow            ;            //////  to indicate overflow and overflow condidtion
    logic                           sb_underflow           ;       
    
// Control Registers ouput signals
    logic  [`DATA_WIDTH-1:0]        sb_start_reg           ;        
    logic  [`DATA_WIDTH-1:0]        sb_stop_reg            ;        
    logic  [`DATA_WIDTH-1:0]        sb_source_addr_reg     ;        
    logic  [`DATA_WIDTH-1:0]        sb_dest_addr_reg       ;        
    logic                           sb_status_reg          ;   

// AXI4 lite Master ouput signals
    logic    [`ADDR_WIDTH-1:0]      sb_M_AW_write_addr     ;    
    logic                           sb_M_AW_valid_addr_o   ; 
    logic    [`DATA_WIDTH-1:0]      sb_M_W_write_data      ; 
    logic                           sb_M_W_data_valid_o    ; 
    logic                           sb_M_W_axi_done        ; 
    logic                           sb_M_B_valid_o         ; 
    logic                           sb_M_B_resp_o          ; 
    logic    [`ADDR_WIDTH-1:0]      sb_M_AR_read_addr      ; 
    logic                           sb_M_AR_valid_addr_o   ; 
    logic                           sb_M_R_ready_o         ; 
    logic    [`DATA_WIDTH-1:0]      sb_M_rd_data_o         ;             


// AXI4 lite Master ouput signals
    logic                           sb_S_AW_ready_o        ; 
    logic                           sb_S_W_ready_o         ; 
    logic                           sb_S_wr_en_o           ; 
    logic                           sb_S_B_ready_o         ; 
    logic                           sb_S_B_resp_o          ; 
    logic                           sb_S_AR_ready_o        ; 
    logic    [`DATA_WIDTH-1:0]      sb_S_R_data_o          ; 
    logic                           sb_S_R_resp_o          ; 
    logic                           sb_S_R_rd_en_o         ; 
    logic                           sb_S_R_valid_o         ; 
    logic    [`ADDR_WIDTH-1:0]      sb_S_wr_addr_o         ; 
    logic    [`DATA_WIDTH-1:0]      sb_S_wr_data_o         ; 
    logic    [`ADDR_WIDTH-1:0]      sb_S_rd_addr_o         ; 






    //reset valid bits
       bit      sb_GP_DMA_status_valid
                ,sb_GP_DMA_wr_en_o_valid
                ,sb_GP_DMA_wr_addr_o_valid
                ,sb_GP_DMA_wr_data_o_valid
                ,sb_GP_DMA_rd_en_o_valid
                ,sb_GP_DMA_rd_addr_o_valid
                ,sb_axi_rd_en_valid         
                ,sb_axi_rd_addr_valid      
                ,sb_axi_wr_en_valid        
                ,sb_axi_wr_addr_valid      
                ,sb_axi_wr_data_valid      
                ,sb_buffer_wr_en_valid     
                ,sb_buffer_wr_data_valid   
                ,sb_buffer_rd_en_valid     
                ,sb_csr_reg_en_valid       
                ,sb_csr_status_reg_valid   
                ,sb_csr_reg_addr_valid     
                ,sb_rd_data_out_valid       
                ,sb_fifo_full_valid         
                ,sb_fifo_empty_valid        
                ,sb_overflow_valid          
                ,sb_underflow_valid         
                ,sb_start_reg_valid         
                ,sb_stop_reg_valid          
                ,sb_source_addr_reg_valid   
                ,sb_dest_addr_reg_valid     
                ,sb_status_reg_valid        
                ,sb_M_AW_write_addr_valid  
                ,sb_M_AW_valid_addr_o_valid 
                ,sb_M_W_write_data_valid    
                ,sb_M_W_data_valid_o_valid  
                ,sb_M_W_axi_done_valid      
                ,sb_M_B_valid_o_valid       
                ,sb_M_B_resp_o_valid        
                ,sb_M_AR_read_addr_valid    
                ,sb_M_AR_valid_addr_o_valid 
                ,sb_M_R_ready_o_valid       
                ,sb_M_rd_data_o_valid       
                ,sb_S_AW_ready_o_valid     
                ,sb_S_W_ready_o_valid       
                ,sb_S_wr_en_o_valid         
                ,sb_S_B_ready_o_valid       
                ,sb_S_B_resp_o_valid        
                ,sb_S_AR_ready_o_valid      
                ,sb_S_R_data_o_valid        
                ,sb_S_R_resp_o_valid        
                ,sb_S_R_rd_en_o_valid       
                ,sb_S_R_valid_o_valid       
                ,sb_S_wr_addr_o_valid       
                ,sb_S_wr_data_o_valid       
                ,sb_S_rd_addr_o_valid          ;


        bit     start_reg_valid
            ,   stop_reg_valid
            ,   src_reg_valid
            ,   dst_reg_valid
            ,   status_reg_valid
            
            ;
    logic  [`DATA_WIDTH-1:0]        sb_ref_start_reg           ;        
    logic  [`DATA_WIDTH-1:0]        sb_ref_stop_reg            ;        
    logic  [`DATA_WIDTH-1:0]        sb_ref_source_addr_reg     ;        
    logic  [`DATA_WIDTH-1:0]        sb_ref_dest_addr_reg       ;        
    logic                           sb_ref_status_reg          ;            
    int count_sq=0,count_mem_valid_start=0;
    seq_item_tb sq_sb[3];


    logic [`ADDR_WIDTH-1:0] read_addr;
    logic [`DATA_WIDTH-1:0] read_data_ref;
    logic [`ADDR_WIDTH-1:0] write_addr;
    logic [`DATA_WIDTH-1:0] write_data_ref;


    memory_a mem_a;
    memory_b mem_b;
  function new (string name = "scoreboard_tb", uvm_component parent=null);
    super.new (name, parent);
  endfunction
	
  function void build_phase (uvm_phase phase);
    sb_port_con1	 = new("sb_port_con1", this);
 //   sb_port_con2	 = new("sb_port_con2", this);
    if(!uvm_config_db#(memory_b)::get(null,"uvm_test_top.env","memory_b_db",mem_b))
    `uvm_fatal("NO CONFIGURATION for memory_b ",{"config Db memory configuration instance must be set for: ",get_full_name(),".mem_b"});

    if(!uvm_config_db#(memory_a)::get(null,"uvm_test_top.env","memory_a_db",mem_a))
    `uvm_fatal("NO CONFIGURATION for memory_a ",{"config Db memory configuration instance must be set for: ",get_full_name(),".mem_a"});


  endfunction


  virtual function void write_con1 (input seq_item_tb seq_item_inst);
    mon_seq_q.push_back(seq_item_inst);
  endfunction

  task run_phase(uvm_phase phase);
    
    seq_item_tb sb_seq_inst;
    
    



    forever 
    begin

    wait(mon_seq_q.size()>0);
        //$display("=================size - queue======%0d",mon_seq_q.size());
        
        if(count_sq<=2)
            begin
                case(count_sq)
                    0:
                        begin
                            sq_sb[0]=mon_seq_q.pop_front();
                            count_sq++;
                        end
                    1:
                        begin
                            sq_sb[1]=mon_seq_q.pop_front();
                            count_sq++;
                        end
                    2:
                        begin
                            sq_sb[2]=mon_seq_q.pop_front();
                            count_sq++;
                        end


                endcase
            end
            else
                begin
                    for(int  i =1; i<=2;i++)
                        begin
                            sq_sb[i-1]=sq_sb[i];
                            if(i==2)
                                begin
                                    sq_sb[i]=mon_seq_q.pop_front();
                                end
                        end
                end
            sb_seq_inst = sq_sb[0]; 
        //------------Inputs-------------------//
        sb_GP_DMA_rstn                          =    sb_seq_inst.GP_DMA_rstn                      ;   
        sb_GP_DMA_sw_rstn                       =    sb_seq_inst.GP_DMA_sw_rstn                   ;
        sb_GP_DMA_en                            =    sb_seq_inst.GP_DMA_en                        ;
        sb_GP_DMA_reg_en                        =    sb_seq_inst.GP_DMA_reg_en                    ;
        sb_GP_DMA_wr_addr                       =    sb_seq_inst.GP_DMA_wr_addr                   ;
        sb_GP_DMA_wr_data                       =    sb_seq_inst.GP_DMA_wr_data                   ;
        sb_GP_DMA_rd_data_i                     =    sb_seq_inst.GP_DMA_rd_data_i                 ;
                         
                          
        //------------Outputs-------------------//
        sb_GP_DMA_status                        =    sb_seq_inst.GP_DMA_status                    ;
        sb_GP_DMA_wr_en_o                       =    sb_seq_inst.GP_DMA_wr_en_o                   ;
        sb_GP_DMA_wr_addr_o                     =    sb_seq_inst.GP_DMA_wr_addr_o                 ; 
        sb_GP_DMA_wr_data_o                     =    sb_seq_inst.GP_DMA_wr_data_o                 ; 
        sb_GP_DMA_rd_en_o                       =    sb_seq_inst.GP_DMA_rd_en_o                   ;
        sb_GP_DMA_rd_addr_o                     =    sb_seq_inst.GP_DMA_rd_addr_o                 ;

        // for reset operation checking
        sb_axi_rd_en                            =    sb_seq_inst.axi_rd_en          ;
        sb_axi_rd_addr                          =    sb_seq_inst.axi_rd_addr        ;
        sb_axi_wr_en                            =    sb_seq_inst.axi_wr_en          ;
        sb_axi_wr_addr                          =    sb_seq_inst.axi_wr_addr        ;
        sb_axi_wr_data                          =    sb_seq_inst.axi_wr_data        ;
        sb_buffer_wr_en                         =    sb_seq_inst.buffer_wr_en       ;
        sb_buffer_wr_data                       =    sb_seq_inst.buffer_wr_data     ;
        sb_buffer_rd_en                         =    sb_seq_inst.buffer_rd_en       ;
        sb_csr_reg_en                           =    sb_seq_inst.csr_reg_en         ;
        sb_csr_status_reg                       =    sb_seq_inst.csr_status_reg     ;
        sb_csr_reg_addr                         =    sb_seq_inst.csr_reg_addr       ;
        sb_rd_data_out                          =    sb_seq_inst.rd_data_out        ;
        sb_fifo_full                            =    sb_seq_inst.fifo_full          ;
        sb_fifo_empty                           =    sb_seq_inst.fifo_empty         ;
        sb_overflow                             =    sb_seq_inst.overflow           ;
        sb_underflow                            =    sb_seq_inst.underflow          ;
        sb_start_reg                            =    sb_seq_inst.start_reg          ;
        sb_stop_reg                             =    sb_seq_inst.stop_reg           ;
        sb_source_addr_reg                      =    sb_seq_inst.source_addr_reg    ;
        sb_dest_addr_reg                        =    sb_seq_inst.dest_addr_reg      ;
        sb_status_reg                           =    sb_seq_inst.status_reg         ;
        sb_M_AW_write_addr                      =    sb_seq_inst.M_AW_write_addr    ;
        sb_M_AW_valid_addr_o                    =    sb_seq_inst.M_AW_valid_addr_o  ;
        sb_M_W_write_data                       =    sb_seq_inst.M_W_write_data     ;
        sb_M_W_data_valid_o                     =    sb_seq_inst.M_W_data_valid_o   ;
        sb_M_W_axi_done                         =    sb_seq_inst.M_W_axi_done       ;
        sb_M_B_valid_o                          =    sb_seq_inst.M_B_valid_o        ;
        sb_M_B_resp_o                           =    sb_seq_inst.M_B_resp_o         ;
        sb_M_AR_read_addr                       =    sb_seq_inst.M_AR_read_addr     ;
        sb_M_AR_valid_addr_o                    =    sb_seq_inst.M_AR_valid_addr_o  ;
        sb_M_R_ready_o                          =    sb_seq_inst.M_R_ready_o        ;
        sb_M_rd_data_o                          =    sb_seq_inst.M_rd_data_o        ;
        sb_S_AW_ready_o                         =    sb_seq_inst.S_AW_ready_o       ;
        sb_S_W_ready_o                          =    sb_seq_inst.S_W_ready_o        ;
        sb_S_wr_en_o                            =    sb_seq_inst.S_wr_en_o          ;
        sb_S_B_ready_o                          =    sb_seq_inst.S_B_ready_o        ;
        sb_S_B_resp_o                           =    sb_seq_inst.S_B_resp_o         ;
        sb_S_AR_ready_o                         =    sb_seq_inst.S_AR_ready_o       ;
        sb_S_R_data_o                           =    sb_seq_inst.S_R_data_o         ;
        sb_S_R_resp_o                           =    sb_seq_inst.S_R_resp_o         ;
        sb_S_R_rd_en_o                          =    sb_seq_inst.S_R_rd_en_o        ;
        sb_S_R_valid_o                          =    sb_seq_inst.S_R_valid_o        ;
        sb_S_wr_addr_o                          =    sb_seq_inst.S_wr_addr_o        ;
        sb_S_wr_data_o                          =    sb_seq_inst.S_wr_data_o        ;
        sb_S_rd_addr_o                          =    sb_seq_inst.S_rd_addr_o        ;



        




        if(sb_GP_DMA_rstn=='b0 || sb_GP_DMA_sw_rstn =='b0  )
            begin
                `uvm_info("[GP DMA-Scoreboard-reset_operation]",$sformatf("[Time:%0t]In the reset stage",$time),UVM_MEDIUM)
                sb_seq_inst.print();
                `uvm_info("[GP DMA-Scoreboard-reset_logic-(sb_GP_DMA_rstn=='b0)]",$sformatf("[Time:%0t]In the reset stage",$time),UVM_MEDIUM)
                
                count_mem_valid_start =0;

                sb_GP_DMA_status_valid       = ( sb_GP_DMA_status     =='b0)?1:0  ;       
                sb_GP_DMA_wr_en_o_valid      = ( sb_GP_DMA_wr_en_o    =='b0)?1:0  ;   
                sb_GP_DMA_wr_addr_o_valid    = ( sb_GP_DMA_wr_addr_o  =='b0)?1:0  ;   
                sb_GP_DMA_wr_data_o_valid    = ( sb_GP_DMA_wr_data_o  =='b0)?1:0  ;   
                sb_GP_DMA_rd_en_o_valid      = ( sb_GP_DMA_rd_en_o    =='b0)?1:0  ;   
                sb_GP_DMA_rd_addr_o_valid    = ( sb_GP_DMA_rd_addr_o  =='b0)?1:0  ;
                sb_axi_rd_en_valid           = ( sb_axi_rd_en           == 'b0 )?1:0    ;     
                sb_axi_rd_addr_valid         = ( sb_axi_rd_addr         == 'b0 )?1:0    ;
                sb_axi_wr_en_valid           = ( sb_axi_wr_en           == 'b0 )?1:0    ;
                sb_axi_wr_addr_valid         = ( sb_axi_wr_addr         == 'b0 )?1:0    ;            
                sb_axi_wr_data_valid         = ( sb_axi_wr_data         == 'b0 )?1:0    ;       
                sb_buffer_wr_en_valid        = ( sb_buffer_wr_en        == 'b0 )?1:0    ;           
                sb_buffer_wr_data_valid      = ( sb_buffer_wr_data      == 'b0 )?1:0    ;           
                sb_buffer_rd_en_valid        = ( sb_buffer_rd_en        == 'b0 )?1:0    ;               
                sb_csr_reg_en_valid          = ( sb_csr_reg_en          == 'b0 )?1:0    ;               
                sb_csr_status_reg_valid      = ( sb_csr_status_reg      == 'b0 )?1:0    ;               
                sb_csr_reg_addr_valid        = ( sb_csr_reg_addr        == 'b0 )?1:0    ;               
                sb_rd_data_out_valid         = ( sb_rd_data_out         == 'b0 )?1:0    ;               
                sb_fifo_full_valid           = ( sb_fifo_full           == 'b0 )?1:0    ;               
                sb_fifo_empty_valid          = ( sb_fifo_empty          == 'b1 )?1:0    ;               
                sb_overflow_valid            = ( sb_overflow            == 'b0 )?1:0    ;               
                sb_underflow_valid           = ( sb_underflow           == 'b0 )?1:0    ;               
                sb_start_reg_valid           = ( sb_start_reg           == 'b0 )?1:0    ;           
                sb_stop_reg_valid            = ( sb_stop_reg            == 'b0 )?1:0    ;           
                sb_source_addr_reg_valid     = ( sb_source_addr_reg     == 'b0 )?1:0    ;           
                sb_dest_addr_reg_valid       = ( sb_dest_addr_reg       == 'b0 )?1:0    ;       
                sb_status_reg_valid          = ( sb_status_reg          == 'b0 )?1:0    ;       
                sb_M_AW_write_addr_valid     = ( sb_M_AW_write_addr     == 'b0 )?1:0    ;       
                sb_M_AW_valid_addr_o_valid   = ( sb_M_AW_valid_addr_o   == 'b0 )?1:0    ;           
                sb_M_W_write_data_valid      = ( sb_M_W_write_data      == 'b0 )?1:0    ;           
                sb_M_W_data_valid_o_valid    = ( sb_M_W_data_valid_o    == 'b0 )?1:0    ;           
                sb_M_W_axi_done_valid        = ( sb_M_W_axi_done        == 'b0 )?1:0    ;           
                sb_M_B_valid_o_valid         = ( sb_M_B_valid_o         == 'b0 )?1:0    ;           
                sb_M_B_resp_o_valid          = ( sb_M_B_resp_o          == 'b0 )?1:0    ;       
                sb_M_AR_read_addr_valid      = ( sb_M_AR_read_addr      == 'b0 )?1:0    ;           
                sb_M_AR_valid_addr_o_valid   = ( sb_M_AR_valid_addr_o   == 'b0 )?1:0    ;           
                sb_M_R_ready_o_valid         = ( sb_M_R_ready_o         == 'b0 )?1:0    ;           
                sb_M_rd_data_o_valid         = ( sb_M_rd_data_o         == 'b0 )?1:0    ;           
                sb_S_AW_ready_o_valid        = ( sb_S_AW_ready_o        == 'b0 )?1:0    ;           
                sb_S_W_ready_o_valid         = ( sb_S_W_ready_o         == 'b0 )?1:0    ;           
                sb_S_wr_en_o_valid           = ( sb_S_wr_en_o           == 'b0 )?1:0    ;           
                sb_S_B_ready_o_valid         = ( sb_S_B_ready_o         == 'b0 )?1:0    ;           
                sb_S_B_resp_o_valid          = ( sb_S_B_resp_o          == 'b1 )?1:0    ;           
                sb_S_AR_ready_o_valid        = ( sb_S_AR_ready_o        == 'b0 )?1:0    ;           
                sb_S_R_data_o_valid          = ( sb_S_R_data_o          == 'b0 )?1:0    ;           
                sb_S_R_resp_o_valid          = ( sb_S_R_resp_o          == 'b1 )?1:0    ;           
                sb_S_R_rd_en_o_valid         = ( sb_S_R_rd_en_o         == 'b0 )?1:0    ;           
                sb_S_R_valid_o_valid         = ( sb_S_R_valid_o         == 'b0 )?1:0    ;           
                sb_S_wr_addr_o_valid         = ( sb_S_wr_addr_o         == 'b0 )?1:0    ;           
                sb_S_wr_data_o_valid         = ( sb_S_wr_data_o         == 'b0 )?1:0    ;           
                sb_S_rd_addr_o_valid         = ( sb_S_rd_addr_o         == 'b0 )?1:0    ;               



                if(     sb_GP_DMA_status_valid 
                     && sb_GP_DMA_wr_en_o_valid
                     && sb_GP_DMA_wr_addr_o_valid
                     && sb_GP_DMA_wr_data_o_valid
                     && sb_GP_DMA_rd_en_o_valid
                     && sb_GP_DMA_rd_addr_o_valid
                     && sb_axi_rd_en_valid           
                     && sb_axi_rd_addr_valid      
                     && sb_axi_wr_en_valid        
                     && sb_axi_wr_addr_valid      
                     && sb_axi_wr_data_valid      
                     && sb_buffer_wr_en_valid     
                     && sb_buffer_wr_data_valid   
                     && sb_buffer_rd_en_valid     
                     && sb_csr_reg_en_valid       
                     && sb_csr_status_reg_valid   
                     && sb_csr_reg_addr_valid     
                     && sb_rd_data_out_valid      
                     && sb_fifo_full_valid        
                     && sb_fifo_empty_valid       
                     && sb_overflow_valid         
                     && sb_underflow_valid        
                     && sb_start_reg_valid        
                     && sb_stop_reg_valid         
                     && sb_source_addr_reg_valid  
                     && sb_dest_addr_reg_valid    
                     && sb_status_reg_valid       
                     && sb_M_AW_write_addr_valid  
                     && sb_M_AW_valid_addr_o_valid
                     && sb_M_W_write_data_valid   
                     && sb_M_W_data_valid_o_valid 
                     && sb_M_W_axi_done_valid     
                     && sb_M_B_valid_o_valid      
                     && sb_M_B_resp_o_valid       
                     && sb_M_AR_read_addr_valid   
                     && sb_M_AR_valid_addr_o_valid
                     && sb_M_R_ready_o_valid      
                     && sb_M_rd_data_o_valid      
                     && sb_S_AW_ready_o_valid     
                     && sb_S_W_ready_o_valid      
                     && sb_S_wr_en_o_valid        
                     && sb_S_B_ready_o_valid      
                     && sb_S_B_resp_o_valid       
                     && sb_S_AR_ready_o_valid     
                     && sb_S_R_data_o_valid       
                     && sb_S_R_resp_o_valid       
                     && sb_S_R_rd_en_o_valid      
                     && sb_S_R_valid_o_valid      
                     && sb_S_wr_addr_o_valid      
                     && sb_S_wr_data_o_valid      
                     && sb_S_rd_addr_o_valid      

                    )
                begin
                `uvm_info("[GP DMA-Scoreboard-Reset_logic-All valids are working]",$sformatf("[Time:%0t] [PASS - Reset Logic] During reset every output is initialised to zero",$time),UVM_MEDIUM)
                end
                else
                begin
                   fork
                        begin
                            if(!sb_GP_DMA_status_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-GP_DMA_status is not_working",$sformatf("[Time:%0t] During reset GP_DMA_status bit is not initialized to default value",$time))
                        end
                        
                        begin
                            if(!sb_GP_DMA_wr_en_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-GP_DMA_wr_en_o is not_working",$sformatf("[Time:%0t] During reset GP_DMA_wr_en_o bit is not initialized to default value",$time))

                        end
                        
                        begin
                            if(!sb_GP_DMA_wr_addr_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-GP_DMA_wr_addr_o is not_working",$sformatf("[Time:%0t] During reset GP_DMA_wr_addr_o bit is not initialized to default value",$time))

                        end
                        
                        begin
                            if(!sb_GP_DMA_wr_data_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-GP_DMA_wr_data_o is not_working",$sformatf("[Time:%0t] During reset GP_DMA_wr_data_o bit is not initialized to default value",$time))

                        end
                        
                        begin
                            if(!sb_GP_DMA_rd_en_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-GP_DMA_rd_en_o is not_working",$sformatf("[Time:%0t] During reset GP_DMA_rd_en_o bit is not initialized to default value",$time))

                        end
                        
                        begin
                            if(!sb_GP_DMA_rd_addr_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-GP_DMA_rd_addr_o is not_working",$sformatf("[Time:%0t] During reset GP_DMA_rd_addr_o bit is not initialized to default value",$time))

                        end
                     


                        begin
                            if(!sb_axi_rd_addr_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_axi_rd_addr is not_working",$sformatf("[Time:%0t] During reset sb_axi_rd_addr bit is not initialized to default value",$time))
                        end       

                        begin
                            if(!sb_axi_wr_en_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_axi_wr_en is not_working",$sformatf("[Time:%0t] During reset sb_axi_wr_en bit is not initialized to default value",$time))
                        end           
                                           
                        begin
                            if(!sb_axi_wr_addr_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_axi_wr_addr is not_working",$sformatf("[Time:%0t] During reset sb_axi_wr_addr bit is not initialized to default value",$time))
                        end      
                                            
                        begin
                            if(!sb_axi_wr_data_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_axi_wr_data is not_working",$sformatf("[Time:%0t] During reset sb_axi_wr_data bit is not initialized to default value",$time))
                        end    
                                              
                        begin
                            if(!sb_buffer_wr_en_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_buffer_wr_en is not_working",$sformatf("[Time:%0t] During reset sb_buffer_wr_en bit is not initialized to default value",$time))
                        end  
                                             
                        begin
                            if(!sb_buffer_wr_data_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_buffer_wr_data is not_working",$sformatf("[Time:%0t] During reset sb_buffer_wr_data bit is not initialized to default value",$time))
                        end 
                                               
                        begin
                            if(!sb_buffer_rd_en_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_buffer_rd_en is not_working",$sformatf("[Time:%0t] During reset sb_buffer_rd_en bit is not initialized to default value",$time))
                        end 
                                                 
                        begin
                            if(!sb_csr_reg_en_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_csr_reg_en is not_working",$sformatf("[Time:%0t] During reset sb_csr_reg_en bit is not initialized to default value",$time))
                        end 
                                             
                        begin
                            if(!sb_csr_status_reg_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_csr_status_reg is not_working",$sformatf("[Time:%0t] During reset sb_csr_status_reg bit is not initialized to default value",$time))
                        end 
                                               
                        begin
                            if(!sb_csr_reg_addr_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_csr_reg_addr is not_working",$sformatf("[Time:%0t] During reset sb_csr_reg_addr bit is not initialized to default value",$time))
                        end 
                                                
                        begin
                            if(!sb_rd_data_out_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_rd_data_out is not_working",$sformatf("[Time:%0t] During reset sb_rd_data_out bit is not initialized to default value",$time))
                        end 
                                                 
                        begin
                            if(!sb_fifo_full_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_fifo_full is not_working",$sformatf("[Time:%0t] During reset sb_fifo_full bit is not initialized to default value",$time))
                        end 
                                                 
                        begin
                            if(!sb_fifo_empty_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_fifo_empty is not_working",$sformatf("[Time:%0t] During reset sb_fifo_empty bit is not initialized to default value",$time))
                        end 
                                                   
                        begin
                            if(!sb_overflow_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_overflow is not_working",$sformatf("[Time:%0t] During reset sb_overflow bit is not initialized to default value",$time))
                        end 
                                                  
                        begin
                            if(!sb_underflow_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_underflow is not_working",$sformatf("[Time:%0t] During reset sb_underflow bit is not initialized to default value",$time))
                        end 
                                                
                        begin
                            if(!sb_start_reg_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_start_reg is not_working",$sformatf("[Time:%0t] During reset sb_start_reg bit is not initialized to default value",$time))
                        end 
                                             
                        begin
                            if(!sb_stop_reg_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_stop_reg is not_working",$sformatf("[Time:%0t] During reset sb_stop_reg bit is not initialized to default value",$time))
                        end 
                                           
                        begin
                            if(!sb_source_addr_reg_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_source_addr_reg is not_working",$sformatf("[Time:%0t] During reset sb_source_addr_reg bit is not initialized to default value",$time))
                        end 
                                             
                        begin
                            if(!sb_dest_addr_reg_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_dest_addr_reg is not_working",$sformatf("[Time:%0t] During reset sb_dest_addr_reg bit is not initialized to default value",$time))
                        end 
                                               
                        begin
                            if(!sb_status_reg_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_status_reg is not_working",$sformatf("[Time:%0t] During reset sb_status_reg bit is not initialized to default value",$time))
                        end 
                                           
                        begin
                            if(!sb_M_AW_write_addr_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_M_AW_write_addr is not_working",$sformatf("[Time:%0t] During reset sb_M_AW_write_addr bit is not initialized to default value",$time))
                        end 
                                           
                        begin
                            if(!sb_M_AW_valid_addr_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_M_AW_valid_addr_o is not_working",$sformatf("[Time:%0t] During reset sb_M_AW_valid_addr_o bit is not initialized to default value",$time))
                        end 
                                           
                        begin
                            if(!sb_M_W_write_data_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_M_W_write_data is not_working",$sformatf("[Time:%0t] During reset sb_M_W_write_data bit is not initialized to default value",$time))
                        end 
                                           
                        begin
                            if(!sb_M_W_data_valid_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_M_W_data_valid_o is not_working",$sformatf("[Time:%0t] During reset sb_M_W_data_valid_o bit is not initialized to default value",$time))
                        end 
                                             
                        begin
                            if(!sb_M_W_axi_done_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_M_W_axi_done is not_working",$sformatf("[Time:%0t] During reset sb_M_W_axi_done bit is not initialized to default value",$time))
                        end 
                                               
                        begin
                            if(!sb_M_B_valid_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_M_B_valid_o is not_working",$sformatf("[Time:%0t] During reset sb_M_B_valid_o bit is not initialized to default value",$time))
                        end 
                                               
                        begin
                            if(!sb_M_B_resp_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_M_B_resp_o is not_working",$sformatf("[Time:%0t] During reset sb_M_B_resp_o bit is not initialized to default value",$time))
                        end 
                                            
                        begin
                            if(!sb_M_AR_read_addr_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_M_AR_read_addr is not_working",$sformatf("[Time:%0t] During reset sb_M_AR_read_addr bit is not initialized to default value",$time))
                        end 
                                           
                        begin
                            if(!sb_M_AR_valid_addr_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_M_AR_valid_addr_o is not_working",$sformatf("[Time:%0t] During reset sb_M_AR_valid_addr_o bit is not initialized to default value",$time))
                        end 
                                               
                        begin
                            if(!sb_M_R_ready_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_M_R_ready_o is not_working",$sformatf("[Time:%0t] During reset sb_M_R_ready_o bit is not initialized to default value",$time))
                        end  
                                                
                        begin
                            if(!sb_M_rd_data_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_M_rd_data_o is not_working",$sformatf("[Time:%0t] During reset sb_M_rd_data_o bit is not initialized to default value",$time))
                        end 
                                               
                        begin
                            if(!sb_S_AW_ready_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_S_AW_ready_o is not_working",$sformatf("[Time:%0t] During reset sb_S_AW_ready_o bit is not initialized to default value",$time))
                        end 
                                                
                        begin
                            if(!sb_S_W_ready_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_S_W_ready_o is not_working",$sformatf("[Time:%0t] During reset sb_S_W_ready_o bit is not initialized to default value",$time))
                        end 
                                                
                        begin
                            if(!sb_S_wr_en_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_S_wr_en_o is not_working",$sformatf("[Time:%0t] During reset sb_S_wr_en_o bit is not initialized to default value",$time))
                        end 
                                               
                        begin
                            if(!sb_S_B_ready_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_S_B_ready_o is not_working",$sformatf("[Time:%0t] During reset sb_S_B_ready_o bit is not initialized to default value",$time))
                        end  
                                                
                        begin
                            if(!sb_S_B_resp_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_S_B_resp_o is not_working",$sformatf("[Time:%0t] During reset sb_S_B_resp_o bit is not initialized to default value",$time))
                        end 
                                              
                        begin
                            if(!sb_S_AR_ready_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_S_AR_ready_o is not_working",$sformatf("[Time:%0t] During reset sb_S_AR_ready_o bit is not initialized to default value",$time))
                        end 
                                                 
                        begin
                            if(!sb_S_R_data_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_S_R_data_o is not_working",$sformatf("[Time:%0t] During reset sb_S_R_data_o bit is not initialized to default value",$time))
                        end 
                                                
                        begin
                            if(!sb_S_R_resp_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_S_R_resp_o is not_working",$sformatf("[Time:%0t] During reset sb_S_R_resp_o bit is not initialized to default value",$time))
                        end 
                                                
                        begin
                            if(!sb_S_R_rd_en_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_S_R_rd_en_o is not_working",$sformatf("[Time:%0t] During reset sb_S_R_rd_en_o bit is not initialized to default value",$time))
                        end 
                                                
                        begin
                            if(!sb_S_R_valid_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_S_R_valid_o is not_working",$sformatf("[Time:%0t] During reset sb_S_R_valid_o bit is not initialized to default value",$time))
                        end 
                                                
                        begin
                            if(!sb_S_wr_addr_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_S_wr_addr_o is not_working",$sformatf("[Time:%0t] During reset sb_S_wr_addr_o bit is not initialized to default value",$time))
                        end 
                                                
                        begin
                            if(!sb_S_wr_data_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_S_wr_data_o is not_working",$sformatf("[Time:%0t] During reset sb_S_wr_data_o bit is not initialized to default value",$time))
                        end 
                                            
                        begin
                            if(!sb_S_rd_addr_o_valid)
                                `uvm_error("GP DMA-Scoreboard-Reset_logic-sb_S_rd_addr_o is not_working",$sformatf("[Time:%0t] During reset sb_S_rd_addr_o bit is not initialized to default value",$time))
                        end 

                   join
                end

            end

            else
            begin
                
               if(sb_GP_DMA_reg_en==1'b1)
                   begin

                      `uvm_info("GP DMA-Scoreboard-reg_en",$sformatf("[Time:%0t]Printing_sequnece_item",$time),UVM_MEDIUM)
                      //sb_seq_inst.print();
                        case(sb_GP_DMA_wr_addr)

                        3'b000: 
                                begin
                                    sb_ref_start_reg = sb_start_reg;
                                    if(sb_ref_start_reg!=sb_GP_DMA_wr_data)
                                    begin
                                        `uvm_error("GP DMA-Scoreboard-reg_en_logic-start_reg is not_working",$sformatf("[Fail] [Time:%0t] During DMA register configuration  start_reg configuration is not done properly\n register_en =%h\nregister_address=%0h\nregister_write_data=%0h\nactual_data_in_the_register_is=%0h",$time,sb_GP_DMA_reg_en,sb_GP_DMA_wr_addr,sb_GP_DMA_wr_data,sb_ref_start_reg))
                                    end
                                    else
                                    begin
                                        `uvm_info("GP DMA-Scoreboard-reg_en_logic-start_reg is working",$sformatf("[PASS] [Time:%0t] During DMA register configuration  start_reg configuration is done properly\n register_en =%h\nregister_address=%0h\nregister_write_data=%0h\nactual_data_in_the_register_is=%0h",$time,sb_GP_DMA_reg_en,sb_GP_DMA_wr_addr,sb_GP_DMA_wr_data,sb_ref_start_reg),UVM_MEDIUM)
                                    end
                                end

                        3'b001:
                                begin
                                    sb_ref_stop_reg = sb_stop_reg;
                                    if(sb_ref_stop_reg!=sb_GP_DMA_wr_data)
                                    begin
                                        `uvm_error("GP DMA-Scoreboard-reg_en_logic-stop_reg; is not_working",$sformatf("[Fail] [Time:%0t] During DMA register configuration  stop_reg configuration is not done properly\n register_en =%h\nregister_address=%0h\nregister_write_data=%0h\nactual_data_in_the_register_is=%0h",$time,sb_GP_DMA_reg_en,sb_GP_DMA_wr_addr,sb_GP_DMA_wr_data,sb_ref_stop_reg))
                                    end
                                    else
                                    begin
                                        `uvm_info("GP DMA-Scoreboard-reg_en_logic-stop_reg is working",$sformatf("[PASS] [Time:%0t] During DMA register configuration  stop_reg configuration is done properly\n register_en =%h\nregister_address=%0h\nregister_write_data=%0h\nactual_data_in_the_register_is=%0h",$time,sb_GP_DMA_reg_en,sb_GP_DMA_wr_addr,sb_GP_DMA_wr_data,sb_ref_stop_reg),UVM_MEDIUM)
                                    end
                                end

                        3'b010:
                                begin
                                    sb_ref_source_addr_reg = sb_source_addr_reg;
                                     if(sb_ref_source_addr_reg!=sb_GP_DMA_wr_data)
                                    begin
                                        `uvm_error("GP DMA-Scoreboard-reg_en_logic-source_addr_reg is not_working",$sformatf("[Fail] [Time:%0t] During DMA register configuration  source_addr_reg configuration is not done properly\n register_en =%h\nregister_address=%0h\nregister_write_data=%0h\nactual_data_in_the_register_is=%0h",$time,sb_GP_DMA_reg_en,sb_GP_DMA_wr_addr,sb_GP_DMA_wr_data,sb_ref_source_addr_reg))
                                    end
                                    else
                                    begin
                                        `uvm_info("GP DMA-Scoreboard-reg_en_logic-source_addr_reg is working",$sformatf("[PASS] [Time:%0t] During DMA register configuration  source_addr_reg configuration is done properly\n register_en =%h\nregister_address=%0h\nregister_write_data=%0h\nactual_data_in_the_register_is=%0h",$time,sb_GP_DMA_reg_en,sb_GP_DMA_wr_addr,sb_GP_DMA_wr_data,sb_ref_source_addr_reg),UVM_MEDIUM)
                                    end                                   
                                end

                        3'b011: 
                                begin
                                    sb_ref_dest_addr_reg = sb_dest_addr_reg;
                                    if(sb_ref_dest_addr_reg!=sb_GP_DMA_wr_data)
                                    begin
                                        `uvm_error("GP DMA-Scoreboard-reg_en_logic-dest_addr_reg is not_working",$sformatf("[Fail] [Time:%0t] During DMA register configuration  dest_addr_reg configuration is not done properly\n register_en =%h\nregister_address=%0h\nregister_write_data=%0h\nactual_data_in_the_register_is=%0h",$time,sb_GP_DMA_reg_en,sb_GP_DMA_wr_addr,sb_GP_DMA_wr_data,sb_ref_dest_addr_reg))
                                    end
                                    else
                                    begin
                                        `uvm_info("GP DMA-Scoreboard-reg_en_logic-dest_addr_reg is working",$sformatf("[PASS] [Time:%0t] During DMA register configuration  dest_addr_reg configuration is done properly\n register_en =%h\nregister_address=%0h\nregister_write_data=%0h\nactual_data_in_the_register_is=%0h",$time,sb_GP_DMA_reg_en,sb_GP_DMA_wr_addr,sb_GP_DMA_wr_data,sb_ref_dest_addr_reg),UVM_MEDIUM)
                                    end
                                end
                        3'b100:
                                begin
                                    sb_ref_status_reg = sb_status_reg;
                                    if(sb_GP_DMA_status!=1'b1 && sb_GP_DMA_wr_data==1'b1 && sb_ref_status_reg==sb_GP_DMA_wr_data)
                                    begin
                                        `uvm_error("GP DMA-Scoreboard-reg_en_logic-status_reg is not_working",$sformatf("[Fail] [Time:%0t] During DMA register configuration  status_reg configuration is not done properly\n register_en =%h\nregister_address=%0h\nregister_write_data=%0h\nactual_data_in_the_register_is=%0h",$time,sb_GP_DMA_reg_en,sb_GP_DMA_wr_addr,sb_GP_DMA_wr_data,sb_ref_status_reg))
                                    end
                                    else
                                    begin
                                        `uvm_info("GP DMA-Scoreboard-reg_en_logic-status_reg is working",$sformatf("[PASS] [Time:%0t] During DMA register configuration  status_reg configuration is done properly\n register_en =%h\nregister_address=%0h\nregister_write_data=%0h\nactual_data_in_the_register_is=%0h",$time,sb_GP_DMA_reg_en,sb_GP_DMA_wr_addr,sb_GP_DMA_wr_data,sb_ref_status_reg),UVM_MEDIUM)
                                    end

                                end


                        endcase
                   end

                   if(sq_sb[1].GP_DMA_rd_en_o && count_mem_valid_start ==0)
                    begin
                        count_mem_valid_start = 1;
                        read_addr = sq_sb[1].GP_DMA_rd_addr_o;
                        read_data_ref = sq_sb[2].GP_DMA_rd_data_i;

                        if(sq_sb[0].GP_DMA_en==1'b1)
                        begin
                            `uvm_info("[PASS]GP_DMA-Scoreboard-GP_DMA_en is working",$sformatf("[PASS] [Time:%0t] GP_DMA_EN is issued fine and Memory read is initiated",$time),UVM_MEDIUM)
                        end
                        else
                        begin
                            `uvm_error("[FAIL]GP_DMA-Scoreboard-GP_DMA_en is not working",$sformatf("[FAIL] [Time:%0t] without GP_DMA_EN is issued Memory read is initiated",$time))
                            //`uvm_info("sq_sb[0]",$sformatf("[Time:%0t] sb_sb[0]",$time),UVM_MEDIUM)
                            //sq_sb[0].print();
                            //`uvm_info("sq_sb[1]",$sformatf("[Time:%0t] sb_sb[1]",$time),UVM_MEDIUM)
                            //sq_sb[1].print();
                            //`uvm_info("sq_sb[2]",$sformatf("[Time:%0t] sb_sb[2]",$time),UVM_MEDIUM)
                            //sq_sb[2].print();
                        end




                    end
                   else if(count_mem_valid_start !=0)
                    begin
                        
                        if(sq_sb[1].stop_reg[0]==1'b1 || sq_sb[1].start_reg[0]==1'b0)
                            begin
                                count_mem_valid_start =0;
                            end
                        else if(sq_sb[1].GP_DMA_wr_en_o ==1'b1 )
                            begin
                                write_addr      =   sq_sb[0].GP_DMA_wr_addr_o;
                                write_data_ref  =   sq_sb[1].GP_DMA_wr_data_o;
                                count_mem_valid_start ++;

                                if(count_mem_valid_start==7)
                                    begin
                                        count_mem_valid_start++;
                                        
                                       if(mem_a.read(read_addr)==mem_b.read(write_addr))
                                           begin
                                                `uvm_info("[PASS]GP_DMA-Scoreboard-Memory_Read_And_Write_Success",$sformatf("[PASS] [Time:%0t] Memory_Read_And_Write_Success\n [Read]Memory_a[%0h]=%0h\n[Write]Memory_b[%0h]=%0h\n",$time,read_addr,read_data_ref,write_addr,write_data_ref),UVM_MEDIUM)
                                           end
                                        else
                                            begin
                                                `uvm_error("[FAIL]GP_DMA-Scoreboard-Memory_Read_And_Write_Failure",$sformatf("[FAIL] [Time:%0t] Memory_Read_And_Write_Failure\n [Read]Memory_a[%0h]=%0h\n[Write]Memory_b[%0h]=%0h\n",$time,read_addr,read_data_ref,write_addr,write_data_ref))
                                            end

                                    end

                            end
                          else
                              begin
                                
                                if(count_mem_valid_start==8)
                                begin
                                    count_mem_valid_start=0;

                                    if(sq_sb[0].GP_DMA_wr_en_o==1'b1 
                                        && sq_sb[2].GP_DMA_status ==1'b1
                                        //&& sq_sb[0].start_reg[0]==1'b1
                                        //&& sq_sb[1].start_reg[0]==1'b1
                                        //&& sq_sb[2].start_reg[0]==1'b1
                                        //&& sq_sb[0].stop_reg[0]==1'b0
                                        //&& sq_sb[1].stop_reg[0]==1'b0
                                        //&& sq_sb[2].stop_reg[0]==1'b0
                                        )
                                    begin
                                                `uvm_info("[PASS]GP_DMA-Scoreboard-GP_DMA_STATUS Success",$sformatf("\n[PASS] [Time:%0t] GP_DMA_STATUS is Success GP_DMA_STATUS=%0h\n",$time,sq_sb[2].GP_DMA_status),UVM_MEDIUM)

                                    end
                                    else
                                    begin
                                                `uvm_error("[FAIL]GP_DMA-Scoreboard-GP_DMA_STATUS Failure",$sformatf("\n[FAIL] [Time:%0t] GP_DMA_STATUS is Failure GP_DMA_STATUS=%0h\n",$time,sq_sb[2].GP_DMA_status))

                                    end
                                end
                                else
                                begin
                                    count_mem_valid_start ++;
                                end
                              end

                    end
                   




                
            end
        
        
    end

    
    
  endtask
  


  
endclass
