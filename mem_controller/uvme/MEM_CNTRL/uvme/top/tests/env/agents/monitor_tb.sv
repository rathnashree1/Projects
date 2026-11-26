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
* File Name :

* Purpose :

* Creation Date : 11-10-2023

* Last Modified : Wed 13 Dec 2023 12:41:07 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/


class monitor_tb extends uvm_monitor;
  `uvm_component_utils(monitor_tb)
 
  virtual mem_cntrl_interface_tb intf; // for sampling DUT data
  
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
    if(!uvm_config_db#(virtual mem_cntrl_interface_tb)::get(this,"","virtual_interface",intf))
    `uvm_fatal(get_name(),$sformatf("monitor: uvm_config_db get failed: intf_DB\n")) 




  endfunction
 
  virtual task run_phase(uvm_phase phase);
    fork

    // ----process 1-------------------------
    begin
      forever
      begin
        seq_item_inst = seq_item_tb::type_id::create("seq_item_inst");
		
        //@(posedge intf.zmc_top_clk); // sampling of data should always be at posedge of clock
	    @(intf.cb);

        seq_item_inst.zmc_top_rstn           =  intf.zmc_top_rstn          ;
        seq_item_inst.zmc_top_sw_rstn        =  intf.zmc_top_sw_rstn       ;
        seq_item_inst.zmc_top_mem_rstn       =  intf.zmc_top_mem_rstn      ;
        seq_item_inst.zmc_top_addr_bus       =  intf.zmc_top_addr_bus      ;
        seq_item_inst.zmc_top_wr_strobe      =  intf.zmc_top_wr_strobe     ;
        seq_item_inst.zmc_top_rd_strobe      =  intf.zmc_top_rd_strobe     ;
        seq_item_inst.zmc_top_wr_en          =  intf.zmc_top_wr_en         ;
        seq_item_inst.zmc_top_write_data_bus =  intf.zmc_top_write_data_bus;
        seq_item_inst.zmc_top_rd_en          =  intf.zmc_top_rd_en         ;
        seq_item_inst.i_psel                 =  intf.i_psel                ;
        seq_item_inst.i_penable              =  intf.i_penable             ;
        seq_item_inst.i_pwrite               =  intf.i_pwrite              ;
        seq_item_inst.i_pwdata               =  intf.i_pwdata              ;
        seq_item_inst.i_paddr                =  intf.i_paddr               ;
        seq_item_inst.i_pstrb                =  intf.i_pstrb               ;
        seq_item_inst.i_ECC_STAUS_REG_clear  =  intf.i_ECC_STAUS_REG_clear ;        
        seq_item_inst.ecc_status_reg         =  intf.ecc_status_reg        ;        
        seq_item_inst.ecc_on_off_reg         =  intf.ecc_on_off_reg        ;        
        seq_item_inst.ecc_en_irq_reg         =  intf.ecc_en_irq_reg        ;        
        seq_item_inst.parity_in              =  intf.parity_in             ; 
        seq_item_inst.sram_int_mem           =  intf.sram_int_mem          ;
        seq_item_inst.ECC_interrupt          =  intf.ECC_interrupt      ;
        seq_item_inst.MEM_rst_ACK            =  intf.MEM_rst_ACK        ;
        seq_item_inst.o_ECC_STAUS_REG        =  intf.o_ECC_STAUS_REG    ;
        seq_item_inst.zmc_top_data_out       =  intf.zmc_top_data_out   ;         
        port_con1.write(seq_item_inst);
        `uvm_info(get_name(),$sformatf("inside monitor run phase printing the seq_item packet at time %0t",$time),UVM_HIGH)
        //seq_item_inst.print();

      end
    end
    // --- process 2--------------------------
/*    begin
      forever 
      begin
        seq_item_con2 = seq_item_tb::type_id::create("seq_item_con2");
        @(negedge intf.rd_clk2);
        seq_item_con2.signal		   = intf.signal		   ;           
        port_con2.write(seq_item_con2);
      end
    end
*/
    join
  endtask
 
endclass

