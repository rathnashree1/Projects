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
* File Name :                       sequence_tb.sv

* Purpose :

* Creation Date : 19-04-2023

* Last Modified : Mon 11 Dec 2023 03:07:02 PM IST

* Created By :                      Mohan

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/



class sequence_tb extends uvm_sequence #(seq_item_tb);
    
    // factory registration for class ->  sequence_tb//
    `uvm_object_utils(sequence_tb)

    // Instance creation for sequence item  //
    seq_item_tb seq_item_inst;
                  bit                        sq_zmc_top_rstn                             ;
                  bit                        sq_zmc_top_sw_rstn                          ;
                  bit                        sq_zmc_top_mem_rstn                         ;
                  bit   [`ADDR_WIDTH-1:0]    sq_zmc_top_addr_bus                         ;     
                  bit   [3:0]                sq_zmc_top_wr_strobe                        ;   
                  bit   [3:0]                sq_zmc_top_rd_strobe                        ;   
                  bit                        sq_zmc_top_wr_en                            ; 
                  bit   [`DATA_WIDTH-1:0]    sq_zmc_top_write_data_bus                   ;
                  bit                        sq_zmc_top_rd_en                            ; 
                                                                                             
//  REGISTERS SIGNALS                                                                        
                  bit                        sq_i_psel                                   ;
                  bit                        sq_i_penable                                ;
                  bit                        sq_i_pwrite                                 ;
                  bit [`DATA_WIDTH-1:0]      sq_i_pwdata                                 ;
                  bit [`REG_ADDR_WIDTH-1:0]  sq_i_paddr                                  ;
                  bit [3:0]                  sq_i_pstrb                                  ;
                  bit                        sq_i_ECC_STAUS_REG_clear                    ;

    int scenario    ;
   // bit reset ;
    // parameterized constructor for this class  sequence_tb//
    function new (string name = "sequence_tb");
        super.new(name);

    endfunction
    
    

    virtual task body();
                // object creation for sequence item //
        //seq_item_inst       =   seq_item_tb::type_id::create("seq_item_inst");

//       if(scenario == 1)
//        begin
//        `uvm_info(get_name(),$sformatf("inside the sequence"),UVM_MEDIUM)
//        
//            repeat(1)
//            begin
//                `uvm_do_with(seq_item_inst,
//                { seq_item_inst.csr_rst== 1;}
//                );
//                // the below -defined 6 steps will be executed.
//        		/*
//            		req = mem_seq_item::type_id::create("req");  //create the req (seq item)
//            		wait_for_grant();                            //wait for grant
//            		assert(req.randomize());                     //randomize the req                   
//            		send_request(req);                           //send req to driver
//            		wait_for_item_done();                        //wait for item done from driver
//            		get_response(rsp);     
//        		*/
//
//                `uvm_info(get_name(),$sformatf("inside sequence: vitual task body ---> uvm_do "),UVM_MEDIUM)
//            end
//        end
//
//        else if(scenario ==2)
//        begin
//            
//            repeat(1)
//            begin
//                 `uvm_do_with(seq_item_inst,
//                { 
//                    seq_item_inst.csr_rst                        ==       csr_rst_sq;
//                    seq_item_inst.pmp_en                         ==       pmp_en_sq;
//                    seq_item_inst.memory_access_write_address    ==       memory_access_write_address_sq;
//                    seq_item_inst.memory_access_write_en         ==       memory_access_write_en_sq;
//                    seq_item_inst.memory_access_read_address     ==       memory_access_read_address_sq;
//                    seq_item_inst.memory_access_read_en          ==       memory_access_read_en_sq;
//                    seq_item_inst.csr_write_data                 ==       csr_write_data_sq;
//                    seq_item_inst.csr_write_addr                 ==       csr_write_addr_sq;
//                    seq_item_inst.csr_write_en                   ==       csr_write_en_sq;
//                    seq_item_inst.kernal_mode_signal             ==       kernal_mode_signal_sq;     
//                    seq_item_inst.machine_mode_valid             ==       machine_mode_valid_sq;     
//                    seq_item_inst.csr_read_addr                  ==       csr_read_addr_sq;
//                    seq_item_inst.csr_read_en                    ==       csr_read_en_sq;
//                                                                                      
//                }
//
//                );
//             
//            end
//        end
// 
        

        if(scenario == 1)
        begin
                repeat(1)
                begin
                    `uvm_do(seq_item_inst);
                end
        end
        else if(scenario ==2)
        begin
            
            repeat(1)
            begin
             //    `uvm_do_with(seq_item_inst,
             //   { 
             //       seq_item_inst.         ==            ; 

             //                                                                         
             //   }

             //   );


                // the below -defined 6 steps will be executed.
        		
            	  req = seq_item_tb::type_id::create("req");  //create the req (seq item)
            	  wait_for_grant();                            //wait for grant
            	  assert(req.randomize() with {
                     req.zmc_top_rstn              ==   sq_zmc_top_rstn                             ;
                     req.zmc_top_sw_rstn           ==   sq_zmc_top_sw_rstn                          ;
                     req.zmc_top_mem_rstn          ==   sq_zmc_top_mem_rstn                         ;
                     req.zmc_top_addr_bus          ==   sq_zmc_top_addr_bus                         ; 
                     req.zmc_top_wr_strobe         ==   sq_zmc_top_wr_strobe                        ; 
                     req.zmc_top_rd_strobe         ==   sq_zmc_top_rd_strobe                        ; 
                     req.zmc_top_wr_en             ==   sq_zmc_top_wr_en                            ; 
                     req.zmc_top_write_data_bus    ==   sq_zmc_top_write_data_bus                   ;
                     req.zmc_top_rd_en             ==   sq_zmc_top_rd_en                            ; 
                     req.i_psel                    ==   sq_i_psel                                   ;
                     req.i_penable                 ==   sq_i_penable                                ;
                     req.i_pwrite                  ==   sq_i_pwrite                                 ;
                     req.i_pwdata                  ==   sq_i_pwdata                                 ;
                     req.i_paddr                   ==   sq_i_paddr                                  ;
                     req.i_pstrb                   ==   sq_i_pstrb                                  ;
                     req.i_ECC_STAUS_REG_clear     ==   sq_i_ECC_STAUS_REG_clear                    ;

                                    });                     //randomize the req                   
            	  //req.print();
                  send_request(req);                           //send req to driver
            	  wait_for_item_done();                        //wait for item done from driver
            	  get_response(rsp);     
        		



             
            end
        end
        
        // csr registers write and read with apb
        else if(scenario ==3)
        begin

            	  req = seq_item_tb::type_id::create("req");  //create the req (seq item)
            	  wait_for_grant();                            //wait for grant
            	  assert(req.randomize() with {
                     req.zmc_top_rstn              ==   'b1                             ;
                     req.zmc_top_sw_rstn           ==   'b1                          ;
                     req.zmc_top_mem_rstn          ==   'b1                         ;
                     req.zmc_top_addr_bus          ==   'b0; //sq_zmc_top_addr_bus                         ; 
                     req.zmc_top_wr_strobe         ==   'b0; //sq_zmc_top_wr_strobe                        ; 
                     req.zmc_top_rd_strobe         ==   'b0   ; //sq_zmc_top_rd_strobe                        ; 
                     req.zmc_top_wr_en             ==   'b0   ; //sq_zmc_top_wr_en                            ; 
                     req.zmc_top_write_data_bus    ==   'b0   ; //sq_zmc_top_write_data_bus                   ;
                     req.zmc_top_rd_en             ==   'b0   ; //sq_zmc_top_rd_en                            ; 
                     req.i_psel                    ==   'b0  ; //sq_i_psel                                   ;
                     req.i_penable                 ==   'b0   ; //sq_i_penable                                ;
                     req.i_pwrite                  ==   'b0   ; //sq_i_pwrite                                 ;
                     req.i_pwdata                  ==   'b0  ; //sq_i_pwdata                                 ;
                     req.i_paddr                   ==   'b0   ; //sq_i_paddr                                  ;
                     req.i_pstrb                   ==   'b0   ; //sq_i_pstrb                                  ;
                     req.i_ECC_STAUS_REG_clear     ==   'b0   ; //sq_i_ECC_STAUS_REG_clear                    ;

                                    });                     //randomize the req                   
            	  //req.print();
                  send_request(req);                           //send req to driver
            	  wait_for_item_done();                        //wait for item done from driver
            	  get_response(rsp); 
                  



            	  req = seq_item_tb::type_id::create("req");  //create the req (seq item)
            	  wait_for_grant();                            //wait for grant
            	  assert(req.randomize() with {
                     req.zmc_top_rstn              ==   'b1                             ;
                     req.zmc_top_sw_rstn           ==   'b1                          ;
                     req.zmc_top_mem_rstn          ==   'b1                         ;
                     req.zmc_top_addr_bus          ==   'b0; //sq_zmc_top_addr_bus                         ; 
                     req.zmc_top_wr_strobe         ==   'b0; //sq_zmc_top_wr_strobe                        ; 
                     req.zmc_top_rd_strobe         ==   'b0   ; //sq_zmc_top_rd_strobe                        ; 
                     req.zmc_top_wr_en             ==   'b0   ; //sq_zmc_top_wr_en                            ; 
                     req.zmc_top_write_data_bus    ==   'b0   ; //sq_zmc_top_write_data_bus                   ;
                     req.zmc_top_rd_en             ==   'b0   ; //sq_zmc_top_rd_en                            ; 
                     req.i_psel                    ==   'b1  ; //sq_i_psel                                   ;
                     req.i_penable                 ==   'b0   ; //sq_i_penable                                ;
                     req.i_pwrite                  ==   sq_i_pwrite                                 ;//'b1   ; 
                     req.i_pwdata                  ==   sq_i_pwdata                                 ;//32'h0000_0011  ; 
                     req.i_paddr                   ==   sq_i_paddr                                  ;//10'h008   ; 
                     req.i_pstrb                   ==   4'hf   ; //sq_i_pstrb                                  ;
                     req.i_ECC_STAUS_REG_clear     ==   'b0   ; //sq_i_ECC_STAUS_REG_clear                    ;

                                    });                     //randomize the req                   
            	  //req.print();
                  send_request(req);                           //send req to driver
            	  wait_for_item_done();                        //wait for item done from driver
            	  get_response(rsp);  


            	  req = seq_item_tb::type_id::create("req");  //create the req (seq item)
            	  assert(req.randomize() with {
                     req.zmc_top_rstn              ==   'b1                             ;
                     req.zmc_top_sw_rstn           ==   'b1                          ;
                     req.zmc_top_mem_rstn          ==   'b1                         ;
                     req.zmc_top_addr_bus          ==   'b0; //sq_zmc_top_addr_bus                         ; 
                     req.zmc_top_wr_strobe         ==   'b0; //sq_zmc_top_wr_strobe                        ; 
                     req.zmc_top_rd_strobe         ==   'b0   ; //sq_zmc_top_rd_strobe                        ; 
                     req.zmc_top_wr_en             ==   'b0   ; //sq_zmc_top_wr_en                            ; 
                     req.zmc_top_write_data_bus    ==   'b0   ; //sq_zmc_top_write_data_bus                   ;
                     req.zmc_top_rd_en             ==   'b0   ; //sq_zmc_top_rd_en                            ; 
                     req.i_psel                    ==   'b1  ; //sq_i_psel                                   ;
                     req.i_penable                 ==   'b1   ; //sq_i_penable                                ;
                     req.i_pwrite                  ==   sq_i_pwrite                                 ;//'b1   ; 
                     req.i_pwdata                  ==   sq_i_pwdata                                 ;//32'h0000_0011  ; 
                     req.i_paddr                   ==   sq_i_paddr                                  ;//10'h008   ; 
                     req.i_pstrb                   ==   4'hf   ; //sq_i_pstrb                                  ;
                     req.i_ECC_STAUS_REG_clear     ==   'b0   ; //sq_i_ECC_STAUS_REG_clear                    ;

                                    });                     //randomize the req                   
            	  //req.print();
                  send_request(req);                           //send req to driver
            	  wait_for_item_done();                        //wait for item done from driver
            	  get_response(rsp); 


        end
        else if(scenario ==4)
        begin
        		
            	  req = seq_item_tb::type_id::create("req");  //create the req (seq item)
            	  wait_for_grant();                            //wait for grant
            	  assert(req.randomize() with {
                     req.zmc_top_rstn              ==   1'b1                             ;
                     req.zmc_top_sw_rstn           ==   1'b1                          ;
                     req.zmc_top_mem_rstn          ==   1'b1                         ;
                     req.zmc_top_addr_bus   inside {[32'h00000000:32'h0000001f]/*,32'h00000000,32'hAAAAAAAA,32'h55555555,32'hffffffff*/};
                     req.zmc_top_wr_strobe  inside {'d0,'d1,'d3,'d15};                                                
                     req.zmc_top_rd_strobe  inside {'d0,'d1,'d3,'d15};                                                            
                     req.zmc_top_wr_en      inside {'b0,'b1};                                                
                     req.zmc_top_write_data_bus inside {32'h00000000,32'hAAAAAAAA,32'h55555555,32'hffffffff};      
                     req.zmc_top_rd_en      inside {'b0,'b1};                                                
                     req.i_psel                    ==   'b0                                   ;
                     req.i_penable                 ==   'b0                                ;
                     req.i_pwrite                  ==   'b0                                ;
                     req.i_pwdata                  ==   'b0                                 ;
                     req.i_paddr                   ==   'b0                                  ;
                     req.i_pstrb                   ==   'b1111                               ;
                     req.i_ECC_STAUS_REG_clear     ==   'b0                    ;
                     req.zmc_top_wr_en != req.zmc_top_rd_en ;
                                    });                     //randomize the req                   
            	  //req.print();
                  send_request(req);                           //send req to driver
            	  wait_for_item_done();                        //wait for item done from driver
            	  get_response(rsp);     
        		

        

        end
        else if(scenario ==5)
        begin
            
            repeat(34)
            begin
             //    `uvm_do_with(seq_item_inst,
             //   { 
             //       seq_item_inst.         ==            ; 

             //                                                                         
             //   }

             //   );

                // the below -defined 6 steps will be executed.
            	  req = seq_item_tb::type_id::create("req");  //create the req (seq item)
            	  wait_for_grant();                            //wait for grant
            	  assert(req.randomize() with {
                     req.zmc_top_rstn              ==   'b1                 ;
                     req.zmc_top_sw_rstn           ==   'b1                 ;
                     req.zmc_top_mem_rstn          ==   'b0                 ;
                     req.zmc_top_addr_bus          ==   'b0                 ; 
                     req.zmc_top_wr_strobe         ==   'b0                 ; 
                     req.zmc_top_rd_strobe         ==   'b0                 ; 
                     req.zmc_top_wr_en             ==   'b0                 ; 
                     req.zmc_top_write_data_bus    ==   'b0                 ;
                     req.zmc_top_rd_en             ==   'b0                 ; 
                     req.i_psel                    ==   'b0                 ;
                     req.i_penable                 ==   'b0                 ;
                     req.i_pwrite                  ==   'b0                 ;
                     req.i_pwdata                  ==   'b0                 ;
                     req.i_paddr                   ==   'b0                 ;
                     req.i_pstrb                   ==   'b0                 ;
                     req.i_ECC_STAUS_REG_clear     ==   'b0                 ;

                                    });                     //randomize the req                   
            	  //req.print();
                  send_request(req);                           //send req to driver
            	  wait_for_item_done();                        //wait for item done from driver
            	  get_response(rsp);     
        		



             
            end
        end
        //write Sequence with write en - stobe and data configurable
        else if(scenario ==6)
        begin
        		
            	  req = seq_item_tb::type_id::create("req");  //create the req (seq item)
            	  wait_for_grant();                            //wait for grant
            	  assert(req.randomize() with {
                     req.zmc_top_rstn              ==   1'b1                             ;
                     req.zmc_top_sw_rstn           ==   1'b1                          ;
                     req.zmc_top_mem_rstn          ==   1'b1                         ;
                     req.zmc_top_addr_bus          ==   sq_zmc_top_addr_bus                         ; 
                     req.zmc_top_wr_strobe         ==   sq_zmc_top_wr_strobe                        ; 
                     req.zmc_top_rd_strobe         ==   'b0                        ; 
                     req.zmc_top_wr_en             ==   1'b1                            ; 
                     req.zmc_top_write_data_bus    ==   sq_zmc_top_write_data_bus                   ;
                     req.zmc_top_rd_en             ==   'b0                            ; 
                     req.i_psel                    ==   'b0                                   ;
                     req.i_penable                 ==   'b0                                ;
                     req.i_pwrite                  ==   'b0                                ;
                     req.i_pwdata                  ==   'b0                                 ;
                     req.i_paddr                   ==   'b0                                  ;
                     req.i_pstrb                   ==   'b0                                  ;
                     req.i_ECC_STAUS_REG_clear     ==   'b0                    ;
                                    });                     //randomize the req                   
            	  //req.print();
                  send_request(req);                           //send req to driver
            	  wait_for_item_done();                        //wait for item done from driver
            	  get_response(rsp);

            	  req = seq_item_tb::type_id::create("req");  //create the req (seq item)
            	  wait_for_grant();                            //wait for grant
            	  assert(req.randomize() with {
                     req.zmc_top_rstn              ==   1'b1                             ;
                     req.zmc_top_sw_rstn           ==   1'b1                          ;
                     req.zmc_top_mem_rstn          ==   1'b1                         ;
                     req.zmc_top_addr_bus          ==   'b0                         ; 
                     req.zmc_top_wr_strobe         ==   'b0                        ; 
                     req.zmc_top_rd_strobe         ==   'b0                        ; 
                     req.zmc_top_wr_en             ==   'b0                            ; 
                     req.zmc_top_write_data_bus    ==   'b0                   ;
                     req.zmc_top_rd_en             ==   'b0                            ; 
                     req.i_psel                    ==   'b0                                   ;
                     req.i_penable                 ==   'b0                                ;
                     req.i_pwrite                  ==   'b0                                ;
                     req.i_pwdata                  ==   'b0                                 ;
                     req.i_paddr                   ==   'b0                                  ;
                     req.i_pstrb                   ==   'b0                                  ;
                     req.i_ECC_STAUS_REG_clear     ==   'b0                    ;
                                    });                     //randomize the req                   
            	  //req.print();
                  send_request(req);                           //send req to driver
            	  wait_for_item_done();                        //wait for item done from driver
            	  get_response(rsp);   
         end
        //read enable is high and rd_strobe and read address is configurable from test 
        else if(scenario ==7)
        begin
        		
            	  req = seq_item_tb::type_id::create("req");  //create the req (seq item)
            	  wait_for_grant();                            //wait for grant
            	  assert(req.randomize() with {
                     req.zmc_top_rstn              ==   1'b1                             ;
                     req.zmc_top_sw_rstn           ==   1'b1                          ;
                     req.zmc_top_mem_rstn          ==   1'b1                         ;
                     req.zmc_top_addr_bus          ==   sq_zmc_top_addr_bus                         ; 
                     req.zmc_top_wr_strobe         ==   'b0                        ; 
                     req.zmc_top_rd_strobe         ==   sq_zmc_top_rd_strobe                        ; 
                     req.zmc_top_wr_en             ==   'b0                            ; 
                     req.zmc_top_write_data_bus    ==   'b0                   ;
                     req.zmc_top_rd_en             ==   1'b1                            ; 
                     req.i_psel                    ==   'b0                                   ;
                     req.i_penable                 ==   'b0                                ;
                     req.i_pwrite                  ==   'b0                                ;
                     req.i_pwdata                  ==   'b0                                 ;
                     req.i_paddr                   ==   'b0                                  ;
                     req.i_pstrb                   ==   'b0                                  ;
                     req.i_ECC_STAUS_REG_clear     ==   'b0                    ;
                                    });                     //randomize the req                   
            	  //req.print();
                  send_request(req);                           //send req to driver
            	  wait_for_item_done();                        //wait for item done from driver
            	  get_response(rsp);     

            	  req = seq_item_tb::type_id::create("req");  //create the req (seq item)
            	  wait_for_grant();                            //wait for grant
            	  assert(req.randomize() with {
                     req.zmc_top_rstn              ==   1'b1                             ;
                     req.zmc_top_sw_rstn           ==   1'b1                          ;
                     req.zmc_top_mem_rstn          ==   1'b1                         ;
                     req.zmc_top_addr_bus          ==   'b0                         ; 
                     req.zmc_top_wr_strobe         ==   'b0                        ; 
                     req.zmc_top_rd_strobe         ==   'b0                        ; 
                     req.zmc_top_wr_en             ==   'b0                            ; 
                     req.zmc_top_write_data_bus    ==   'b0                   ;
                     req.zmc_top_rd_en             ==   'b0                            ; 
                     req.i_psel                    ==   'b0                                   ;
                     req.i_penable                 ==   'b0                                ;
                     req.i_pwrite                  ==   'b0                                ;
                     req.i_pwdata                  ==   'b0                                 ;
                     req.i_paddr                   ==   'b0                                  ;
                     req.i_pstrb                   ==   'b0                                  ;
                     req.i_ECC_STAUS_REG_clear     ==   'b0                    ;
                                    });                     //randomize the req                   
            	  //req.print();
                  send_request(req);                           //send req to driver
            	  wait_for_item_done();                        //wait for item done from driver
            	  get_response(rsp); 



         end
        `uvm_info(get_name(),$sformatf("sequnece done"),UVM_MEDIUM)
    endtask
endclass
