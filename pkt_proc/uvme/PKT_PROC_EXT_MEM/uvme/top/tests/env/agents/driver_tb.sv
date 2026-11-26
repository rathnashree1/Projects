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
* File Name : driver_tb

* Purpose : driver

* Creation Date : 20-11-2023

* Last Modified : Thu 30 Nov 2023 04:05:17 PM IST

* Created By : Rathnasree 

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/



// here this driver is a component // 
class driver_tb extends uvm_driver #(seq_item_tb);
    // factory registration //
   `uvm_component_utils(driver_tb) 
    
    // virtual interface //
    virtual pkt_proc_ext_mem_interface_tb intf;

    // sequence handle //
    seq_item_tb seq_item_inst;
    //int graceClocks;
    

    // parameterised constructor //
    function new(string name    = "driver_tb", uvm_component parent);
        super.new(name,parent);
    endfunction

    // build phase //
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        //`uvm_fatal(!(uvm_config_db#(virtual interface_tb)::get(this, "", "virtual_interface", intf)),"[driver_tb.sv]\terror while getting the interface from config DB")
         if(!uvm_config_db#(virtual pkt_proc_ext_mem_interface_tb)::get(this, "", "virtual_interface", intf))
            `uvm_fatal("NO_VIF",{"virtual interface must be set for: ",get_full_name(),".intf -> interface instance"})
    endfunction

   // reset logic ------------------------------------------
   task reset_phase(uvm_phase phase);
        super.reset_phase(phase);
  
        // during reset, drive all the inputs zero 
        intf.pp_resetn  <=  'b0;
        intf.enq_req_i  <=  'b0;
        intf.wr_data_i  <=  'b0;
        intf.in_sop_i   <=  'b0;
        intf.in_eop_i   <=  'b0;
        intf.deq_req_i  <=  'b0;
        intf.packet_len <=  'b0;
        intf.pp_type    <=  'b0;
        intf.pp_prior   <=  'b0;

    endtask

    // run phase //
    virtual task run_phase(uvm_phase phase);
        super.run_phase(phase);

	    // taking seq_item from sequence and driving on interface -----------------
	    forever
	        begin

                seq_item_port.get_next_item(seq_item_inst);
                fork
                    begin
	                    @(negedge intf.wr_rd_clock); 
	                    `uvm_info(get_name(),$sformatf(" inside driver - run phase "),UVM_MEDIUM)
                         
                        if(seq_item_inst.pp_resetn=='b0)
                        begin
                            reset_task();
                        end
                        else if(seq_item_inst.pp_resetn=='b1 && seq_item_inst.enq_req_i==1)
                        begin
                            enq_req();
                        end
                        else if(seq_item_inst.pp_resetn=='b1 && seq_item_inst.deq_req_i==1)
                        begin
                            deq_req();
                        end                        
 
                    end
                join
	  
                `uvm_info(get_name(),$sformatf("inside driver - run phase - done"),UVM_MEDIUM)
      
                seq_item_port.item_done(seq_item_inst);
	
        	end
    endtask

task reset_task();
    intf.enq_req_i  <=  'b0                    ;
    intf.wr_data_i  <=  'b0                    ;
    intf.in_sop_i   <=  'b0                    ;
    intf.in_eop_i   <=  'b0                    ;
    intf.deq_req_i  <=  'b0                    ;
    intf.packet_len <=  'b0                    ;
    intf.pp_type    <=  'b0                    ;
    intf.pp_prior   <=  'b0                    ;
endtask

task enq_req();
     intf.pp_resetn  <=  seq_item_inst.pp_resetn  ;
     intf.enq_req_i  <=  seq_item_inst.enq_req_i  ;
     intf.wr_data_i  <=  seq_item_inst.wr_data_i  ;
     intf.in_sop_i   <=  seq_item_inst.in_sop_i   ;
     intf.in_eop_i   <=  seq_item_inst.in_eop_i   ;
     intf.deq_req_i  <=  seq_item_inst.deq_req_i  ;
     intf.packet_len <=  seq_item_inst.packet_len ;
     intf.pp_type    <=  seq_item_inst.pp_type    ;
     intf.pp_prior   <=  seq_item_inst.pp_prior   ;
endtask

task deq_req();
     intf.pp_resetn  <=  seq_item_inst.pp_resetn  ;
     intf.enq_req_i  <=  seq_item_inst.enq_req_i  ;
     intf.wr_data_i  <=  seq_item_inst.wr_data_i  ;
     intf.in_sop_i   <=  seq_item_inst.in_sop_i   ;
     intf.in_eop_i   <=  seq_item_inst.in_eop_i   ;
     intf.deq_req_i  <=  seq_item_inst.deq_req_i  ;
     intf.packet_len <=  seq_item_inst.packet_len ;
     intf.pp_type    <=  seq_item_inst.pp_type    ;
     intf.pp_prior   <=  seq_item_inst.pp_prior   ;
endtask
        

endclass
