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

* Purpose :                         scoreboard for Mem Contrl with ecc

* Creation Date : 29-04-2023

* Last Modified : Tue 07 Mar 2023 10:25:13 PM IST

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


    //inputs
       logic                        sb_zmc_top_rstn                ; 
       logic                        sb_zmc_top_sw_rstn             ; 
       logic                        sb_zmc_top_mem_rstn            ; 
       logic   [`ADDR_WIDTH-1:0]    sb_zmc_top_addr_bus            ; 
       logic   [3:0]                sb_zmc_top_wr_strobe           ; 
       logic   [3:0]                sb_zmc_top_rd_strobe           ; 
       logic                        sb_zmc_top_wr_en               ; 
       logic   [`DATA_WIDTH-1:0]    sb_zmc_top_write_data_bus      ; 
       logic                        sb_zmc_top_rd_en               ; 

    //  Memory controller control_registers signals_
       logic                          sb_i_psel                    ; 
       logic                          sb_i_penable                 ; 
       logic                          sb_i_pwrite                  ; 
       logic   [`DATA_WIDTH-1:0]      sb_i_pwdata                  ;  
       logic   [`REG_ADDR_WIDTH-1:0]  sb_i_paddr                   ;  
       logic   [3:0]                  sb_i_pstrb                   ;  
       logic                          sb_i_ECC_STAUS_REG_clear     ;  
      
      // outputs
       logic   [`DATA_WIDTH-1:0]      sb_zmc_top_data_out          ; 
       logic                          sb_ECC_interrupt             ; 
       logic   [`DATA_WIDTH-1:0]      sb_o_ECC_STAUS_REG           ; 
       logic                          sb_MEM_rst_ACK               ; 

       //SRAM Internal Memory 
       logic   [`MEMORY_DATA_WIDTH-1:0]   sb_sram_int_mem  [0:`DATA_WIDTH-1]     ;
      
        // Control Registers ouput signals
       logic  [`DATA_WIDTH-1:0]        sb_status_reg           ;        
       logic  [`DATA_WIDTH-1:0]        sb_ecc_on_off_reg           ;        
       logic  [`DATA_WIDTH-1:0]        sb_ecc_en_irq_reg               ;   

        // Parity  bits 
        logic [`PARITY_BITS:1]         sb_parity_out             ;
        logic [`PARITY_BITS:1]         sb_parity_r             ;
        

       seq_item_tb                     sq_sb[3];
       int  count_sq=0;
       logic  [`DATA_WIDTH-1:0]        sb_data_in_r             ;
       

  function new (string name = "scoreboard_tb", uvm_component parent=null);
    super.new (name, parent);
  endfunction
	
  function void build_phase (uvm_phase phase);
    sb_port_con1	 = new("sb_port_con1", this);
 //   sb_port_con2	 = new("sb_port_con2", this);
   

  endfunction


  virtual function void write_con1 (input seq_item_tb seq_item_inst);
    mon_seq_q.push_back(seq_item_inst);
  endfunction

  task run_phase(uvm_phase phase);
    
    seq_item_tb sb_seq_inst;
    
    forever 
    begin

    wait(mon_seq_q.size()>0);
       // $display("=================size - queue======%0d",mon_seq_q.size());
        
        if(count_sq<=2)
            begin
                case(count_sq)
                    0:
                        begin
                            sq_sb[0]=mon_seq_q.pop_front();
                           `uvm_info(get_name(),$sformatf("scoreboard run phase-printing seq item packet sq_sb[0] at time %0t",$time),UVM_MEDIUM)
                            //sq_sb[0].print();
                            count_sq++;
                        end
                    1:
                        begin
                            sq_sb[1]=mon_seq_q.pop_front();
                            `uvm_info(get_name(),$sformatf("scoreboard run phase-printing seq item packet sq_sb[1] at time %0t",$time),UVM_MEDIUM)
                            sq_sb[1].print();
                            count_sq++;
                        end
                    2:
                        begin
                            sq_sb[2]=mon_seq_q.pop_front();
                            `uvm_info(get_name(),$sformatf("scoreboard run phase-printing seq item packet sq_sb[2] at time %0t",$time),UVM_MEDIUM)
                            //sq_sb[2].print();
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
                                    //sq_sb[i].print();
                                end
                        end

                                       `uvm_info(get_name(),$sformatf("scoreboard run phase-printing seq item packet sb_seq_inst at time %t",$time),UVM_MEDIUM)
                end
                 sb_seq_inst = sq_sb[0]; 
            sb_seq_inst.print();
            
                       //end
        //------------Inputs-------------------//
        sb_zmc_top_rstn             =    sb_seq_inst.zmc_top_rstn          ;         
        sb_zmc_top_sw_rstn          =    sb_seq_inst.zmc_top_sw_rstn       ;
        sb_zmc_top_mem_rstn         =    sb_seq_inst.zmc_top_mem_rstn      ; 
        sb_zmc_top_addr_bus         =    sb_seq_inst.zmc_top_addr_bus      ;    
        sb_zmc_top_wr_strobe        =    sb_seq_inst.zmc_top_wr_strobe     ; 
        sb_zmc_top_rd_strobe        =    sb_seq_inst.zmc_top_rd_strobe     ; 
        sb_zmc_top_wr_en            =    sb_seq_inst.zmc_top_wr_en         ; 
        sb_zmc_top_write_data_bus   =    sb_seq_inst.zmc_top_write_data_bus;
        sb_zmc_top_rd_en            =    sb_seq_inst.zmc_top_rd_en         ; 
        sb_i_psel                   =    sb_seq_inst.i_psel                ;               
        sb_i_penable                =    sb_seq_inst.i_penable             ;
        sb_i_pwrite                 =    sb_seq_inst.i_pwrite              ;
        sb_i_pwdata                 =    sb_seq_inst.i_pwdata              ;
        sb_i_paddr                  =    sb_seq_inst.i_paddr               ;
        sb_i_pstrb                  =    sb_seq_inst.i_pstrb               ;
                                        
                   
        //------------Outputs-------------------//
        sb_zmc_top_data_out                     =    sb_seq_inst.zmc_top_data_out                 ;
        sb_ECC_interrupt                        =    sb_seq_inst.ECC_interrupt                    ;
        sb_o_ECC_STAUS_REG                      =    sb_seq_inst.o_ECC_STAUS_REG                  ; 
        sb_MEM_rst_ACK                          =    sb_seq_inst.MEM_rst_ACK                      ; 
       
 
 //Scoreboard reference logic - It is having different steps
 //Step 1 - Reset logic checker where the reference logic is in task reset_task 
 //Step 2 - Disable reset and register access - check the register values
 //Step 3 - read and write with ECC off and ECC on with parity check
 //Reset logic 
        if(sb_zmc_top_rstn=='b0 || sb_zmc_top_sw_rstn =='b0  ) 
            begin
                `uvm_info("[MEM_CNTRL-Scoreboard-reset_operation]",$sformatf("[Time:%0t]In the reset stage",$time),UVM_MEDIUM)

                //Calling reset task
                reset_task();
                
                //Checker logic checking the output data in the memory 
                assert(sb_zmc_top_data_out == sb_seq_inst.zmc_top_data_out)
                    begin
                        `uvm_info("[MEM_CNTRL-Scoreboard-reset_logic-(sb_zmc_top_rstn=='b0)]",$sformatf("[Time:%0t]In the reset stage------[PASS]------",$time),UVM_MEDIUM)
                    end
                else
                    begin
                        `uvm_error("[MEM_CNTRL-Scoreboard-reset_operation]",$sformatf("[Time:%0t]In the reset stage-----[FAIL]-----",$time))
                    end
 
            end
//Disable reset and register access
        else if(sb_zmc_top_rstn == 'b1 || sb_zmc_top_sw_rstn == 'b1 )
        begin
                `uvm_info("[MEM_CNTRL-Scoreboard-reset active high operation]",$sformatf("[Time:%0t]",$time),UVM_MEDIUM)

                //Calling register configuration task
                control_reg_write(sq_sb[0]);
                
                //checker for register access
                 if(sq_sb[0].i_psel)
                    begin
                        `uvm_info("[MEM_CNTRL-Scoreboard-control and status register write_read_operation]",$sformatf("[Time:%0t]In the write read stage",$time),UVM_MEDIUM)
                $display("Pse:%0h",sb_seq_inst.i_pwrite);                        
                        if(sb_seq_inst.i_pwrite)
                        begin
                $display("Psel:%0h",sb_seq_inst.i_pwrite); 

                //check the interrupt register value
                            if(sq_sb[1].i_penable && sb_seq_inst.i_paddr==32'h4)
                                begin
                                    assert(sq_sb[2].ecc_en_irq_reg == sb_ecc_en_irq_reg)
                                        begin
                                            `uvm_info("[MEM_CNTRL-Scoreboard-register_logic]",$sformatf("[Time:%0t]ECC INTERRUPT ENABLE REGISTER WRITE-OPERATION------[PASS]------",$time),UVM_MEDIUM)
                                        end
                                    else  
                                        begin
                                            `uvm_error("[MEM_CNTRL-Scoreboard-register_logic]",$sformatf("[Time:%0t]ECC INTERRUPT ENABLE REGISTER WRITE-OPERATION-----[FAIL]-----",$time))
                                        end
                                end

                                //check the ecc on off register value
                            else if(sq_sb[1].i_penable && sb_seq_inst.i_paddr==32'h8)
                                begin
                                    assert(sq_sb[2].ecc_on_off_reg == sb_ecc_on_off_reg)
                                        begin
                                            `uvm_info("[MEM_CNTRL-Scoreboard-register_logic]",$sformatf("[Time:%0t]ECC ON OFF REGISTER WRITE-OPERATION------[PASS]-----ecc=%0h",$time,sb_ecc_on_off_reg),UVM_MEDIUM)
                                        end
                                    else  
                                        begin
                                            `uvm_error("[MEM_CNTRL-Scoreboard-register_logic]",$sformatf("[Time:%0t]ECC ON OFF REGISTER WRITE-OPERATION -----[FAIL]-----",$time))
                                        end
                                end
                 end

                 //if ecc off check with mem write and read
        else if(!sq_sb[0].ecc_on_off_reg)
                     `uvm_info("[MEM_CNTRL-Scoreboard-Memory write read stage without ecc]",$sformatf("[Time:%0t]In the write read stage",$time),UVM_MEDIUM)
                     begin
                        
                        //Call task memory accessing without ecc
                        memory_write_read_without_ecc(sb_seq_inst,sb_zmc_top_write_data_bus);
                        sq_sb[0].print();
                        if(`GLOBAL_RESET == 1 && sq_sb[0].zmc_top_wr_en)
                            begin

                            //check the data in the memory if write operation is happening
                                assert(sb_sram_int_mem[sb_zmc_top_addr_bus] == sq_sb[2].sram_int_mem[sb_zmc_top_addr_bus])
                                    `uvm_info("[MEM_CNTRL-Scoreboard-memory_logic]",$sformatf("[Time:%0t]MEMORY WRITE-OPERATION------[PASS]------",$time),UVM_MEDIUM)
                                else
                                    `uvm_error("[MEM_CNTRL-Scoreboard-memory_logic]",$sformatf("[Time:%0t]MEMORY WRITE-OPERATION -----[FAIL]-----",$time))
                            end
                        else if(`GLOBAL_RESET == 1 && sq_sb[1].zmc_top_rd_en)
                            begin

                            //check the data in the output data signal if read operation is happening 
                                assert(sb_zmc_top_data_out == sq_sb[2].zmc_top_data_out) 
                                    `uvm_info("[MEM_CNTRL-Scoreboard-memory_logic]",$sformatf("[Time:%0t]MEMORY READ-OPERATION------[PASS]------",$time),UVM_MEDIUM)
                                else
                                    `uvm_error("[MEM_CNTRL-Scoreboard-memory_logic]",$sformatf("[Time:%0t]MEMORY READ-OPERATION -----[FAIL]-----",$time))
                            end

                        end
                end
                        //ECC enable do parity check
        /*   else if(sq_sb[0].ecc_on_off_reg)
                     `uvm_info("[MEM_CNTRL-Scoreboard-Memory write read stage without ecc]",$sformatf("[Time:%0t]In the write read stage=",$time),UVM_MEDIUM)
                     sq_sb[0].print();
                     begin
                        
                        //Call task memory accessing without ecc
                        memory_write_with_ecc(sb_seq_inst);
                      //  sq_sb[0].print();
                        if(`GLOBAL_RESET == 1 && sq_sb[0].zmc_top_wr_en)
                            begin

                            //check the data in the memory if write operation is happening
                                assert(sb_sram_int_mem[sb_zmc_top_addr_bus] == sq_sb[2].sram_int_mem[sb_zmc_top_addr_bus])
                                    `uvm_info("[MEM_CNTRL-Scoreboard-memory_logic]",$sformatf("[Time:%0t]MEMORY WRITE-OPERATION------[PASS]------",$time),UVM_MEDIUM)
                                else
                                    `uvm_error("[MEM_CNTRL-Scoreboard-memory_logic]",$sformatf("[Time:%0t]MEMORY WRITE-OPERATION -----[FAIL]-----",$time))
                            end
                             error_det_cor(sb_seq_inst);   
                                 assert(sb_status_reg == sq_sb[2].ecc_status_reg)
                                    `uvm_info("[MEM_CNTRL-Scoreboard-memory_logic]",$sformatf("[Time:%0t]Checking status register------[PASS]------",$time),UVM_MEDIUM)
                                else
                                    `uvm_error("[MEM_CNTRL-Scoreboard-memory_logic]",$sformatf("[Time:%0t]Checking status register -----[FAIL]-----",$time))
                            end
                        end
                        else if(`GLOBAL_RESET == 1 && sq_sb[0].zmc_top_rd_en)
                            begin

                            //check the data in the output data signal if read operation is happening 
                                assert(sb_zmc_top_data_out == sq_sb[2].zmc_top_data_out) 
                                    `uvm_info("[MEM_CNTRL-Scoreboard-memory_logic]",$sformatf("[Time:%0t]MEMORY READ-OPERATION------[PASS]------",$time),UVM_MEDIUM)
                                else
                                    `uvm_error("[MEM_CNTRL-Scoreboard-memory_logic]",$sformatf("[Time:%0t]MEMORY READ-OPERATION -----[FAIL]-----",$time))
                            end*/

                        end
          

  endtask

  //Reference logic
//step 1 - reset task
  task reset_task();
         
    sb_zmc_top_data_out         =  'b0;        
    sb_ECC_interrupt            =  'b0;
    sb_o_ECC_STAUS_REG          =  'b0;
    sb_MEM_rst_ACK              =  'b0;
    sb_ecc_en_irq_reg           =  'b0;
    sb_ecc_on_off_reg           =  'b0;
    sb_parity_out               =  'b0;
  endtask 

//step 2 - Reg write 
  task control_reg_write(seq_item_tb sb_seq_inst);
    if(sb_i_psel && sb_i_pwrite && sq_sb[1].i_penable && sb_seq_inst.i_paddr == 32'h4)// write to the interrupt register
        begin
           sb_ecc_en_irq_reg   = sb_seq_inst.i_pwdata;
        end
    else if(sb_i_psel && sb_i_pwrite && sq_sb[1].i_penable && sq_sb[1].i_paddr == 32'h8) // write data to the ecc on off register
        begin
           sb_ecc_on_off_reg   = sb_seq_inst.i_pwdata;
           $display("data=%0h,address=%0h",sq_sb[1].i_pwdata,sq_sb[1].i_paddr);
        end 
   endtask

//step 3 - In step 2 there are different steps again divided
//step 3a - Memory write and read without ecc
//step 3b - Memory write and read with ecc using parity calculation

//Memory write read task without ecc enable
   task memory_write_read_without_ecc(seq_item_tb sb_seq_inst,logic sb_zmc_top_write_data_bus);
   logic [`DATA_WIDTH-1:0] datain;
      `uvm_info("[MEM_CNTRL-Scoreboard-memory_logic-task]",$sformatf("[Time:%0t]MEMORY WRITE-OPERATION",$time),UVM_MEDIUM)
      sb_seq_inst.print();
      datain = sb_zmc_top_write_data_bus;
      sb_zmc_top_wr_en = sb_seq_inst.zmc_top_wr_en;
      
      $display("wr_en=%0h", sb_seq_inst.zmc_top_wr_en);
     if(sb_zmc_top_wr_en)begin
         case(sb_zmc_top_wr_strobe) //write the data wrt the strobe
                4'h1: begin sb_sram_int_mem[sb_zmc_top_addr_bus] = {27'b0,datain[7:4],1'b0,datain[3:1],1'b0,datain[0],3'b0};end //write 8 bit data
                4'h3: begin sb_sram_int_mem[sb_zmc_top_addr_bus] = {18'b0,datain[15:11],1'b0,datain[10:4],1'b0,datain[3:1],1'b0,datain[0],3'b0}; end //write 16 bit data
                4'h15: begin sb_sram_int_mem[sb_zmc_top_addr_bus] = {1'b0,datain[31:26],1'b0,datain[25:11],1'b0,datain[10:4],1'b0,datain[3:1],1'b0,datain[0],3'b0}; end //write 32 bit data
         endcase
         end
      else if(sb_zmc_top_rd_en) begin
         case(sb_zmc_top_rd_strobe)  //read the data wrt the strobe
             4'h1: begin sb_zmc_top_data_out = {24'b0,datain[7:0]} ; end //read 8 bit data
             4'h3: begin sb_zmc_top_data_out = {18'b0,datain[15:0]}; end //read 16 bit data
             4'h15:begin sb_zmc_top_data_out = {datain[31:0]}; end  // read 32 bit data
             
         endcase
         end
    endtask

//Parity calculation
//For parity calculation we are using data masking - Here there are 7 parity bits where P[0] will be combining of all other 6 parity bits.
//For other 6 parity calculation, need to consider respective data bits as shown below in declaration.
//That value depending on the places of memory datawidth which is 39 bit.
//So, leaving places of parity and considering below bits converted from binary to hexadecimal.
//After and operation, we will get particular data bits which will calculate parity where we will do xor with datain.
//Since for data masking we are doing and operation with datain to get particular parity
  task parity_calc_write_with_encoded_data(logic sb_zmc_top_write_data_bus,logic [`DATA_WIDTH-1:0] sb_encoded_data);
    logic [`DATA_WIDTH-1:0] datain                         ;
    logic   data_in, parity_in, parity_bit                 ;
    logic [`DATA_WIDTH-1:0] sb_parity_mask1 = 32'h56AA_8D5B;//P[1]=0, 1, 3, 4, 6, 8, 10, 11, 13, 15, 17, 19, 21, 23, 25, 26, 28 and 30 
    logic [`DATA_WIDTH-1:0] sb_parity_mask2 = 32'h9B33_363D;//P[2]=0, 2, 3, 5, 6, 9, 10, 12, 13, 16, 17, 20, 21, 24, 25, 27, 28 and 31.
    logic [`DATA_WIDTH-1:0] sb_parity_mask3 = 32'hE3C3_C78E;//P[3]=1, 2, 3, 7, 8, 9, 10, 14, 15, 16, 17, 22, 23, 24, 25, 29, 30 and 31.
    logic [`DATA_WIDTH-1:0] sb_parity_mask4 = 32'h03FC_07F0;//P[4]=4, 5, 6, 7, 8, 9, 10, 18, 19, 20, 21, 22, 23, 24 and 25
    logic [`DATA_WIDTH-1:0] sb_parity_mask5 = 32'h03FF_F800;//P[5]=11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24 and 25.
    logic [`DATA_WIDTH-1:0] sb_parity_mask6 = 32'hFC00_0000;//P[6]=26, 27, 28, 29, 30 and 31
    logic [`DATA_WIDTH-1:0] sb_parity1                     ;
    logic [`DATA_WIDTH-1:0] sb_parity2                     ;
    logic [`DATA_WIDTH-1:0] sb_parity3                     ;
    logic [`DATA_WIDTH-1:0] sb_parity4                     ;
    logic [`DATA_WIDTH-1:0] sb_parity5                     ;
    logic [`DATA_WIDTH-1:0] sb_parity6                     ;

 //Data will be stored wrt the strobe value   
    datain = sb_zmc_top_write_data_bus;
        case(sb_zmc_top_wr_strobe) 
            4'h1    :begin sb_data_in_r = {24'd0,datain[7:0]}    ; end
            4'h3    :begin sb_data_in_r = {16'd0,datain[15:0]}   ; end
            4'h15   :begin sb_data_in_r = {datain}               ; end
        
        endcase

//Data masking the input data
    sb_parity1 = datain & sb_parity_mask1;
    sb_parity2 = datain & sb_parity_mask2;
    sb_parity3 = datain & sb_parity_mask3;
    sb_parity4 = datain & sb_parity_mask4;
    sb_parity5 = datain & sb_parity_mask5;
    sb_parity6 = datain & sb_parity_mask6;

//Xor operation to get parity output
    sb_parity_out[1] ^= sb_parity1;
    sb_parity_out[2] ^= sb_parity2;
    sb_parity_out[3] ^= sb_parity3;
    sb_parity_out[4] ^= sb_parity4;
    sb_parity_out[5] ^= sb_parity5;
    sb_parity_out[6] ^= sb_parity6;
    
//get final datainput and parity input to get parity bit    
    data_in ^= datain;
    parity_in ^= sb_parity_out;

//Final parity output
    parity_bit = data_in ^ parity_in;

// Encoded data which will be stored in the memory
    sb_encoded_data = {datain[31:26],sb_parity_out[6],datain[25:11],sb_parity_out[5],datain[10:4],sb_parity_out[4],datain[3:1],sb_parity_out[3],datain[0],sb_parity_out[2:1],parity_bit};
    
  endtask

//Mmeory write and read with ecc
  task memory_write_with_ecc(seq_item_tb sb_seq_inst);
    logic [`DATA_WIDTH-1:0]sb_encoded_data;

    //calling parity calculation task
    parity_calc_write_with_encoded_data(sb_zmc_top_write_data_bus,sb_encoded_data);
 
    sb_zmc_top_wr_en = sb_seq_inst.zmc_top_wr_en;
    if(sb_zmc_top_wr_en) begin
        sb_sram_int_mem[sb_zmc_top_addr_bus] = sb_encoded_data; //writing encoded data
    end
  endtask

//After encoding need to decode the data using parity decoding logic where specifies having single bit error or double bit error
  task parity_calc_read_by_decoding_data();
    logic [`MEMORY_DATA_WIDTH-1:0] sb_rd_decode_data        ;
    logic [`PARITY_BITS-1:0] sb_parity_dec_rd              ;
    logic [`DATA_WIDTH-1:0] sb_decoded_data                 ;
    logic [`DATA_WIDTH-1:0] sb_parity_mask1 = 32'h56AA_8D5B ;
    logic [`DATA_WIDTH-1:0] sb_parity_mask2 = 32'h9B33_363D ;
    logic [`DATA_WIDTH-1:0] sb_parity_mask3 = 32'hE3C3_C78E ;
    logic [`DATA_WIDTH-1:0] sb_parity_mask4 = 32'h03FC_07F0 ;
    logic [`DATA_WIDTH-1:0] sb_parity_mask5 = 32'h03FF_F800 ;
    logic [`DATA_WIDTH-1:0] sb_parity_mask6 = 32'hFC00_0000 ;
    logic [`PARITY_BITS-1:0] sb_parity_rd_out               ;
    logic [`DATA_WIDTH-1:0] sb_parity1_rd                   ;
    logic [`DATA_WIDTH-1:0] sb_parity2_rd                   ;
    logic [`DATA_WIDTH-1:0] sb_parity3_rd                   ;
    logic [`DATA_WIDTH-1:0] sb_parity4_rd                   ;
    logic [`DATA_WIDTH-1:0] sb_parity5_rd                   ;
    logic [`DATA_WIDTH-1:0] sb_parity6_rd                   ;
    logic   rd_data, rd_parity, rd_parity_bit               ;
    logic [`MEMORY_DATA_WIDTH-1:0] index                    ;

//sample the data from memory
    if(sb_zmc_top_rd_en) begin
        sb_rd_decode_data = sb_sram_int_mem[sb_zmc_top_addr_bus];
    end

//separate parity with the data in the sampled data
    for(index=0;index<39;index++) begin
    if((index >= 0) && ((index & (index - 1)) == 0)) begin
        sb_parity_dec_rd = sb_rd_decode_data[index];
    end
    else begin   
        sb_decoded_data = sb_rd_decode_data[index];
    end
    end
 
 //take final parity
    sb_parity1_rd = (sb_decoded_data & sb_parity_mask1) ^ sb_parity_dec_rd[1]   ;
    sb_parity2_rd = (sb_decoded_data & sb_parity_mask2) ^ sb_parity_dec_rd[2]   ;
    sb_parity3_rd = (sb_decoded_data & sb_parity_mask3) ^ sb_parity_dec_rd[3]   ;
    sb_parity4_rd = (sb_decoded_data & sb_parity_mask4) ^ sb_parity_dec_rd[4]   ;
    sb_parity5_rd = (sb_decoded_data & sb_parity_mask5) ^ sb_parity_dec_rd[5]   ;
    sb_parity6_rd = (sb_decoded_data & sb_parity_mask6) ^ sb_parity_dec_rd[6]   ;

    sb_parity_rd_out[1] ^= sb_parity1_rd        ;
    sb_parity_rd_out[2] ^= sb_parity2_rd        ;
    sb_parity_rd_out[3] ^= sb_parity3_rd        ;
    sb_parity_rd_out[4] ^= sb_parity4_rd        ;
    sb_parity_rd_out[5] ^= sb_parity5_rd        ;
    sb_parity_rd_out[6] ^= sb_parity6_rd        ;

    rd_data ^= sb_decoded_data                  ;
    rd_parity ^= sb_parity_rd_out[6:1]          ;
    
    sb_parity_rd_out[0] = sb_decoded_data ^ rd_parity ;
  endtask

//Error detect and correct 
  task error_det_cor(seq_item_tb sb_seq_inst);
    logic [`PARITY_BITS-1:0] sb_parity_dec_rd              ;

   
   //Enable ecc on off register
   control_reg_write(sb_seq_inst);

    //check there is any error
    if(sb_ecc_on_off_reg[0] && sb_zmc_top_rd_en ) begin

        //enable interrupt access by configuring the data to the interrupt enable register
      control_reg_write(sb_seq_inst);
      if(sb_ecc_en_irq_reg[0]) begin

        //call function decoding parity task
        parity_calc_read_by_decoding_data();

        //check the error 
        if(sb_parity_dec_rd[0]==0 && sb_parity_dec_rd[6:1]==0) begin
            sb_status_reg = 2'b00;
        end
        else if(sb_parity_dec_rd[0]==1 && sb_parity_dec_rd[6:1]!=0) begin
            sb_status_reg = 2'b01;
        end
        else if(sb_parity_dec_rd[0]==0 && sb_parity_dec_rd[6:1]!=0) begin
            sb_status_reg = 2'b10;
        end
       end
     end


  endtask
        

        


    
       
        

       


endclass
