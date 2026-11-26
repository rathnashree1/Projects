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

* Purpose :                 driver

* Creation Date : 19-04-2023

* Last Modified : Tue 07 Nov 2023 06:43:51 PM IST

* Created By :                                      Mohan 

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/



// here this driver is a component // 
class driver_tb extends uvm_driver #(seq_item_tb);
    // factory registration //
   `uvm_component_utils(driver_tb) 
    
    // virtual interface //
    virtual mem_cntrl_interface_tb intf;

    // sequence handle //
    seq_item_tb seq_item_inst;
    int graceClocks;
    

    // parameterised constructor //
    function new(string name    = "driver_tb", uvm_component parent);
        super.new(name,parent);
    endfunction

    // build phase //
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        //`uvm_fatal(!(uvm_config_db#(virtual interface_tb)::get(this, "", "virtual_interface", intf)),"[driver_tb.sv]\terror while getting the interface from config DB")
         if(!uvm_config_db#(virtual mem_cntrl_interface_tb)::get(this, "", "virtual_interface", intf))
            `uvm_fatal("NO_VIF",{"virtual interface must be set for: ",get_full_name(),".intf -> interface instance"})
    endfunction


    // run phase //
    virtual task run_phase(uvm_phase phase);
        super.run_phase(phase);

        graceClocks = $urandom_range(2,4); 

	    // reset logic ------------------------------------------
        // during reset, drive all the inputs zero or dummy value
        
        // initial delay for setteling down of the DUT and all. //
        repeat(graceClocks)
        begin
        intf.zmc_top_rstn           <=  'b0;
        intf.zmc_top_sw_rstn        <=  'b0;
        intf.zmc_top_mem_rstn       <=  'b0;
        intf.zmc_top_addr_bus       <=  'b0;
        intf.zmc_top_wr_strobe      <=  'b0;
        intf.zmc_top_rd_strobe      <=  'b0;
        intf.zmc_top_wr_en          <=  'b0;
        intf.zmc_top_write_data_bus <=  'b0;
        intf.zmc_top_rd_en          <=  'b0;
        intf.i_psel                 <=  'b0;
        intf.i_penable              <=  'b0;
        intf.i_pwrite               <=  'b0;
        intf.i_pwdata               <=  'b0;
        intf.i_paddr                <=  'b0;
        intf.i_pstrb                <=  'b0;
        intf.i_ECC_STAUS_REG_clear  <=  'b0;
	    @(negedge intf.zmc_top_clk); 
        end

	    // taking seq_item from sequence and driving on interface -----------------
	    forever
	        begin

                seq_item_port.get_next_item(seq_item_inst);
                fork
                    begin
	                    @(negedge intf.zmc_top_clk); 
	                    `uvm_info(get_name(),$sformatf(" inside driver - run phase "),UVM_MEDIUM)
                        
                        if(seq_item_inst.zmc_top_rstn=='b0 || seq_item_inst.zmc_top_sw_rstn == 'b0 )
                        begin
                            intf.zmc_top_rstn           <=  seq_item_inst.zmc_top_rstn             ;
                            intf.zmc_top_sw_rstn        <=  seq_item_inst.zmc_top_sw_rstn          ;
                            intf.zmc_top_mem_rstn       <=  'b0;
                            intf.zmc_top_addr_bus       <=  'b0;
                            intf.zmc_top_wr_strobe      <=  'b0;
                            intf.zmc_top_rd_strobe      <=  'b0;
                            intf.zmc_top_wr_en          <=  'b0;
                            intf.zmc_top_write_data_bus <=  'b0;
                            intf.zmc_top_rd_en          <=  'b0;
                            intf.i_psel                 <=  'b0;
                            intf.i_penable              <=  'b0;
                            intf.i_pwrite               <=  'b0;
                            intf.i_pwdata               <=  'b0;
                            intf.i_paddr                <=  'b0;
                            intf.i_pstrb                <=  'b0;
                            intf.i_ECC_STAUS_REG_clear  <=  'b0;
                        end
                        else
                        begin

                            intf.zmc_top_rstn           <=  seq_item_inst.zmc_top_rstn             ;
                            intf.zmc_top_sw_rstn        <=  seq_item_inst.zmc_top_sw_rstn          ;
                            intf.zmc_top_mem_rstn       <=  seq_item_inst.zmc_top_mem_rstn         ;
                            intf.zmc_top_addr_bus       <=  seq_item_inst.zmc_top_addr_bus         ;
                            intf.zmc_top_wr_strobe      <=  seq_item_inst.zmc_top_wr_strobe        ;
                            intf.zmc_top_rd_strobe      <=  seq_item_inst.zmc_top_rd_strobe        ;
                            intf.zmc_top_wr_en          <=  seq_item_inst.zmc_top_wr_en            ;
                            intf.zmc_top_write_data_bus <=  seq_item_inst.zmc_top_write_data_bus   ;
                            intf.zmc_top_rd_en          <=  seq_item_inst.zmc_top_rd_en            ;

                        end


                                           
	  
	                    //graceClocks = $urandom_range(5,10); 
	                    //repeat(graceClocks) @(negedge intf.GP_DMA_clk);
                    end

                    begin
                         @(posedge intf.zmc_top_clk); 
	                    `uvm_info(get_name(),$sformatf(" inside driver - run phase posedge block"),UVM_MEDIUM)
                        
                        if(seq_item_inst.zmc_top_rstn=='b0 || seq_item_inst.zmc_top_sw_rstn == 'b0 )
                        begin
                            intf.i_psel                 <=  'b0;
                            intf.i_penable              <=  'b0;
                            intf.i_pwrite               <=  'b0;
                            intf.i_pwdata               <=  'b0;
                            intf.i_paddr                <=  'b0;
                            intf.i_pstrb                <=  'b0;
                            intf.i_ECC_STAUS_REG_clear  <=  'b0;
                        end
                        else
                        begin
                            intf.i_psel                 <=  seq_item_inst.i_psel                   ;
                            intf.i_penable              <=  seq_item_inst.i_penable                ;
                            intf.i_pwrite               <=  seq_item_inst.i_pwrite                 ;
                            intf.i_pwdata               <=  seq_item_inst.i_pwdata                 ;
                            intf.i_paddr                <=  seq_item_inst.i_paddr                  ;
                            intf.i_pstrb                <=  seq_item_inst.i_pstrb                  ;
                            intf.i_ECC_STAUS_REG_clear  <=  seq_item_inst.i_ECC_STAUS_REG_clear    ;

                        end


                    end
                join
	  
                `uvm_info(get_name(),$sformatf("inside driver - run phase - done"),UVM_MEDIUM)
      
                seq_item_port.item_done(seq_item_inst);
	
        	end
    endtask


endclass
