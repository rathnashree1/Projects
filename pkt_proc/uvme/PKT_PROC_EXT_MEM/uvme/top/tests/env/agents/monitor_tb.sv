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
* File Name : monitor_tb.sv

* Purpose : Monitor for packet processor external memory

* Creation Date : 20-11-2023

* Last Modified : Wed 06 Dec 2023 02:47:12 PM IST

* Created By : Rathnasree

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/


class monitor_tb extends uvm_monitor;
  `uvm_component_utils(monitor_tb)
 
  virtual pkt_proc_ext_mem_interface_tb intf; // for sampling DUT data
  
  seq_item_tb seq_item_inst; // transaction to scoreboard and coverage
  int count = 0 ;
  //seq_item_tb seq_item_con2;

  
  uvm_analysis_port #(seq_item_tb) port_con1; // TLM ports
  //uvm_analysis_port #(seq_item_tb) port_con2;
 
  function new (string name, uvm_component parent);
    super.new(name, parent);
  endfunction
 
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    port_con1     = new("port_con1", this); 
    //port_con2     = new("port_con2", this);  

    // Interface : to sample all the signal values of the DUT	
    if(!uvm_config_db#(virtual pkt_proc_ext_mem_interface_tb)::get(this,"","virtual_interface",intf))
    `uvm_fatal(get_name(),$sformatf("monitor: uvm_config_db get failed: intf_DB\n")) 




  endfunction
 
  virtual task run_phase(uvm_phase phase);
   // fork

    // ----process 1-------------------------
   // begin
      forever
      begin
        seq_item_inst = seq_item_tb::type_id::create("seq_item_inst");
		
        @(posedge intf.wr_rd_clock); // sampling of data should always be at posedge of clock
	    //@(intf.cb);

        seq_item_inst.pp_resetn    =  intf.pp_resetn   ;
        seq_item_inst.enq_req_i    =  intf.enq_req_i   ;
        seq_item_inst.wr_data_i    =  intf.wr_data_i   ;
        seq_item_inst.in_sop_i     =  intf.in_sop_i    ;
        seq_item_inst.in_eop_i     =  intf.in_eop_i    ;
        seq_item_inst.deq_req_i    =  intf.deq_req_i   ;
        seq_item_inst.packet_len   =  intf.packet_len  ;
        seq_item_inst.pp_type      =  intf.pp_type     ;
        seq_item_inst.pp_prior     =  intf.pp_prior    ;
        seq_item_inst.pp_empty     =  intf.pp_empty    ;
        seq_item_inst.packet_drop  =  intf.packet_drop ;
        seq_item_inst.pp_rd_data   =  intf.pp_rd_data  ;
        seq_item_inst.pp_out_sop   =  intf.pp_out_sop  ;
        seq_item_inst.pp_out_eop   =  intf.pp_out_eop  ;
        seq_item_inst.pp_full      =  intf.pp_full     ;
        seq_item_inst.pp_overflow  =  intf.pp_overflow ;
        seq_item_inst.pp_underflow =  intf.pp_underflow;
        seq_item_inst.pp_afull     =  intf.pp_afull    ;
        seq_item_inst.pp_aempty    =  intf.pp_aempty   ;
                      
        port_con1.write(seq_item_inst);
        seq_item_inst.print();

      end
   // end
   /* // --- process 2--------------------------
    begin
      forever 
      begin
        seq_item_con2 = seq_item_tb::type_id::create("seq_item_con2");
        @(negedge intf.rd_clk2);
        seq_item_con2.signal		   = intf.signal		   ;           
        port_con2.write(seq_item_con2);
      end
    end

    join*/
  endtask
 
endclass

