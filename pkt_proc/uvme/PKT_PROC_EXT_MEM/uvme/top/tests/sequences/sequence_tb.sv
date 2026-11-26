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
* File Name :  sequence_tb.sv

* Purpose : sequence for pp external memory

* Creation Date : 20-11-2023

* Last Modified : Wed 06 Dec 2023 11:49:11 PM IST

* Created By :Rathnasree

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/



class sequence_tb extends uvm_sequence#(seq_item_tb);

    `uvm_object_utils(sequence_tb)

    seq_item_tb seq_item_inst;

    int                     scenario        ;
    bit                     seq_pp_rst      ;
    bit                     seq_enq_req     ;
    bit [`DATA_WIDTH-1:0]    seq_wr_data     ;
    bit                     seq_in_sop      ;
    bit                     seq_in_eop      ;
    bit                     seq_deq_req     ;
    bit [4:0]               seq_packet_len  ;
    bit [1:0]               seq_pp_type     ;
    bit [1:0]               seq_pp_prior    ;
    bit                     seq_pp_empty    ;
    bit                     seq_packet_drop ;
    bit [`DATA_WIDTH-1:0]    seq_pp_rd_data  ;
    bit                     seq_pp_out_sop  ;
    bit                     seq_pp_out_eop  ;
    bit                     seq_pp_full     ;
    bit                     seq_pp_overflow ;
    bit                     seq_pp_underflow;
    bit                     seq_pp_afull    ;
    bit                     seq_pp_aempty   ;



     function new(string name="sequence_tb");
        super.new(name);
    endfunction

    virtual task body();
        if(scenario == 1)
            begin
        `uvm_info(get_name(),$sformatf("inside the sequence"),UVM_MEDIUM)
        
            repeat(1)
            begin
                `uvm_do_with(seq_item_inst,
                { seq_item_inst.pp_resetn== seq_pp_rst;}
                );
         end
         end

        else if(scenario == 2)
            begin
            `uvm_info(get_name(),$sformatf("inside sequence scenario 2"),UVM_MEDIUM)

            begin
                `uvm_do_with(seq_item_inst,
                {seq_item_inst.pp_resetn == seq_pp_rst    ;
                seq_item_inst.enq_req_i == seq_enq_req   ;
                seq_item_inst.wr_data_i == seq_wr_data   ;
                seq_item_inst.in_sop_i  == seq_in_sop    ;
                seq_item_inst.in_eop_i  == seq_in_eop    ;
                seq_item_inst.deq_req_i == seq_deq_req   ;
                seq_item_inst.packet_len == seq_packet_len;
                seq_item_inst.pp_type   == seq_pp_type   ;
                seq_item_inst.pp_prior  == seq_pp_prior  ;
                
                });
               end
        end

               
         else if(scenario == 3)
             begin
             `uvm_info(get_name(),$sformatf("inside sequence scenario 3"),UVM_MEDIUM)

             begin
                `uvm_do_with(seq_item_inst,
                {seq_item_inst.deq_req_i == 1;});
             end
          end

                `uvm_info(get_name(),$sformatf("inside sequence: vitual task body ---> uvm_do "),UVM_MEDIUM)
            


            endtask
endclass

    
