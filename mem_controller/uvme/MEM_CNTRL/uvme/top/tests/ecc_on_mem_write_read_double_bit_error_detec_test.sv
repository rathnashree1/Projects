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

* Creation Date : 15-11-2023

* Last Modified : Tue 21 Nov 2023 01:49:07 AM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/


class double_bit_mask;
    
    rand bit [39:0] mask_bit_data;
    
    function new();
        `uvm_info("Bit_MASK_Randomize",$sformatf("[Double Bit Mask]Randomization is happening on double bit mask",mask_bit_data),UVM_MEDIUM)
    endfunction
    constraint mask_bit {
            $countones(mask_bit_data)==2;
            unique{mask_bit_data};
        }
    function void post_randomize();
        `uvm_info("Bit_MASK_Randomize",$sformatf("[Double Bit Mask] Randomized data:%39b ",mask_bit_data),UVM_MEDIUM)
    endfunction
endclass

class ecc_on_mem_write_read_double_bit_error_detec_test extends base_test;
    
    // factory registration for this base_test class 
    `uvm_component_utils(ecc_on_mem_write_read_double_bit_error_detec_test)

    logic [39:0] written_data ;

    logic [32:0] data [0:3] = {32'hffff_ffff,32'h0000_0000,32'haaaa_aaaa,32'h5555_5555};
    logic [3:0] strobe [0:2] = {4'd15,4'd3,4'd1};
    logic [39:0] bit_mask;
    int bit_const;


    double_bit_mask mask_handle; 

    // parameterized constructor for this base_test component //
    function new(string name ,uvm_component parent);
        super.new(name,parent);
    endfunction
    
    // build Phase  //
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
    endfunction





    task run_phase(uvm_phase phase);
        phase.raise_objection(this);
	
        `uvm_info(get_name(),$sformatf("inside ecc_on_mem_write_read_double_bit_error_detec_test start"),UVM_MEDIUM)
        
       //Memory reset  
        seq_inst.scenario               =   5   ;
        seq_inst.start(env_inst.agent_inst.sequencer_inst);
        mask_handle = new();
        
        
        //`uvm_info(get_name(),$sformatf("[BAABA]randomized data:%39b ",mask_handle.mask_bit_data),UVM_MEDIUM)

       //ecc_reg_on  Write 
        seq_inst.scenario               =   3   ;
        seq_inst.sq_i_pwrite            =   1'b1   ;
        seq_inst.sq_i_paddr             =   10'h008   ;
        seq_inst.sq_i_pwdata            =   32'h0000_0001   ;
        seq_inst.start(env_inst.agent_inst.sequencer_inst);
        //ecc_irg_on  Write 
        seq_inst.scenario               =   3   ;
        seq_inst.sq_i_pwrite            =   1'b1   ;
        seq_inst.sq_i_paddr             =   10'h004   ;
        seq_inst.sq_i_pwdata            =   32'h0000_0001   ;
        seq_inst.start(env_inst.agent_inst.sequencer_inst);       

    for(int bit_loc=0;bit_loc<=39;bit_loc++)
    begin
        foreach(data[i])
        begin
            foreach(strobe[j])
            begin
                for (int addr=0;addr<='d31;addr++)
                begin
                     
                    // write data to the 32 location of SRAM
                    seq_inst.scenario               =   6   ;
                    seq_inst.sq_zmc_top_addr_bus                 =   addr   ;
                    seq_inst.sq_zmc_top_wr_strobe                =   strobe[j]            ;
                    seq_inst.sq_zmc_top_write_data_bus           =   data[i]   ;
                    seq_inst.start(env_inst.agent_inst.sequencer_inst);
                    repeat(3) @(posedge intf.zmc_top_clk);
                    written_data = intf.DUT_sampled_sram_int_mem[addr];

                    //bit_masking
                    mask_handle.randomize();
                    written_data = written_data ^ mask_handle.mask_bit_data;
                    
                    //double bit error injection on random two locations from lsb side to msb side of data
                    intf.sram_int_mem[addr]= written_data  ;
         
         //parity 0//
         //intf.sram_int_mem[31]=  {written_data[39:1],!written_data[0]}  ;
                    
                    // read data from the all locations iteratively from SRAM
                    seq_inst.scenario               =   7   ;
                    seq_inst.sq_zmc_top_addr_bus                 =   addr   ;
                    seq_inst.sq_zmc_top_rd_strobe                =   strobe[j]            ;
                    seq_inst.start(env_inst.agent_inst.sequencer_inst);
           
                    repeat(4) @(posedge intf.zmc_top_clk);
                    
                    

                end
            end
        end
    end


       //ecc_reg_off  Write 
        seq_inst.scenario               =   3   ;
        seq_inst.sq_i_pwrite            =   1'b1   ;
        seq_inst.sq_i_paddr             =   10'h008   ;
        seq_inst.sq_i_pwdata            =   32'h0000_0000   ;
        seq_inst.start(env_inst.agent_inst.sequencer_inst);
        //ecc_irg_on  Write 
        seq_inst.scenario               =   3   ;
        seq_inst.sq_i_pwrite            =   1'b1   ;
        seq_inst.sq_i_paddr             =   10'h004   ;
        seq_inst.sq_i_pwdata            =   32'h0000_0001   ;
        seq_inst.start(env_inst.agent_inst.sequencer_inst);  

    for(int bit_loc=0;bit_loc<=39;bit_loc++)
    begin
        foreach(data[i])
        begin
            foreach(strobe[j])
            begin
                for (int addr=0;addr<='d31;addr++)
                begin
                     
                    // write data to the 32 location of SRAM
                    seq_inst.scenario               =   6   ;
                    seq_inst.sq_zmc_top_addr_bus                 =   addr   ;
                    seq_inst.sq_zmc_top_wr_strobe                =   strobe[j]            ;
                    seq_inst.sq_zmc_top_write_data_bus           =   data[i]   ;
                    seq_inst.start(env_inst.agent_inst.sequencer_inst);
                    repeat(3) @(posedge intf.zmc_top_clk);
                    written_data = intf.DUT_sampled_sram_int_mem[addr];

                    //bit_masking
                    mask_handle.randomize();
                    written_data = written_data ^ mask_handle.mask_bit_data;
                    
                    //double bit error injection on random two locations from lsb side to msb side of data
                    intf.sram_int_mem[addr]= written_data  ;
         
         //parity 0//
         //intf.sram_int_mem[31]=  {written_data[39:1],!written_data[0]}  ;
                    
                    // read data from the all locations iteratively from SRAM
                    seq_inst.scenario               =   7   ;
                    seq_inst.sq_zmc_top_addr_bus                 =   addr   ;
                    seq_inst.sq_zmc_top_rd_strobe                =   strobe[j]            ;
                    seq_inst.start(env_inst.agent_inst.sequencer_inst);
           
                    repeat(4) @(posedge intf.zmc_top_clk);
                    
                    

                end
            end
        end
    end


       //ecc_reg_on  Write 
        seq_inst.scenario               =   3   ;
        seq_inst.sq_i_pwrite            =   1'b1   ;
        seq_inst.sq_i_paddr             =   10'h008   ;
        seq_inst.sq_i_pwdata            =   32'h0000_0001   ;
        seq_inst.start(env_inst.agent_inst.sequencer_inst);
        //ecc_irg_off  Write 
        seq_inst.scenario               =   3   ;
        seq_inst.sq_i_pwrite            =   1'b1   ;
        seq_inst.sq_i_paddr             =   10'h004   ;
        seq_inst.sq_i_pwdata            =   32'h0000_0000   ;
        seq_inst.start(env_inst.agent_inst.sequencer_inst);  

    for(int bit_loc=0;bit_loc<=39;bit_loc++)
    begin
        foreach(data[i])
        begin
            foreach(strobe[j])
            begin
                for (int addr=0;addr<='d31;addr++)
                begin
                     
                    // write data to the 32 location of SRAM
                    seq_inst.scenario               =   6   ;
                    seq_inst.sq_zmc_top_addr_bus                 =   addr   ;
                    seq_inst.sq_zmc_top_wr_strobe                =   strobe[j]            ;
                    seq_inst.sq_zmc_top_write_data_bus           =   data[i]   ;
                    seq_inst.start(env_inst.agent_inst.sequencer_inst);
                    repeat(3) @(posedge intf.zmc_top_clk);
                    written_data = intf.DUT_sampled_sram_int_mem[addr];

                    //bit_masking
                    mask_handle.randomize();
                    written_data = written_data ^ mask_handle.mask_bit_data;
                    
                    //double bit error injection on random two locations from lsb side to msb side of data
                    intf.sram_int_mem[addr]= written_data  ;
         
         //parity 0//
         //intf.sram_int_mem[31]=  {written_data[39:1],!written_data[0]}  ;
                    
                    // read data from the all locations iteratively from SRAM
                    seq_inst.scenario               =   7   ;
                    seq_inst.sq_zmc_top_addr_bus                 =   addr   ;
                    seq_inst.sq_zmc_top_rd_strobe                =   strobe[j]            ;
                    seq_inst.start(env_inst.agent_inst.sequencer_inst);
           
                    repeat(4) @(posedge intf.zmc_top_clk);
                    
                    

                end
            end
        end
    end




       //ecc_reg_off  Write 
        seq_inst.scenario               =   3   ;
        seq_inst.sq_i_pwrite            =   1'b1   ;
        seq_inst.sq_i_paddr             =   10'h008   ;
        seq_inst.sq_i_pwdata            =   32'h0000_0000   ;
        seq_inst.start(env_inst.agent_inst.sequencer_inst);
        //ecc_irg_on  Write 
        seq_inst.scenario               =   3   ;
        seq_inst.sq_i_pwrite            =   1'b1   ;
        seq_inst.sq_i_paddr             =   10'h004   ;
        seq_inst.sq_i_pwdata            =   32'h0000_0001   ;
        seq_inst.start(env_inst.agent_inst.sequencer_inst);  


       //ecc_reg_off  Write 
        seq_inst.scenario               =   3   ;
        seq_inst.sq_i_pwrite            =   1'b1   ;
        seq_inst.sq_i_paddr             =   10'h008   ;
        seq_inst.sq_i_pwdata            =   32'h0000_0000   ;
        seq_inst.start(env_inst.agent_inst.sequencer_inst);
        //ecc_irg_on  Write 
        seq_inst.scenario               =   3   ;
        seq_inst.sq_i_pwrite            =   1'b1   ;
        seq_inst.sq_i_paddr             =   10'h004   ;
        seq_inst.sq_i_pwdata            =   32'h0000_0000   ;
        seq_inst.start(env_inst.agent_inst.sequencer_inst);  
    for(int bit_loc=0;bit_loc<=39;bit_loc++)
    begin
        foreach(data[i])
        begin
            foreach(strobe[j])
            begin
                for (int addr=0;addr<='d31;addr++)
                begin
                     
                    // write data to the 32 location of SRAM
                    seq_inst.scenario               =   6   ;
                    seq_inst.sq_zmc_top_addr_bus                 =   addr   ;
                    seq_inst.sq_zmc_top_wr_strobe                =   strobe[j]            ;
                    seq_inst.sq_zmc_top_write_data_bus           =   data[i]   ;
                    seq_inst.start(env_inst.agent_inst.sequencer_inst);
                    repeat(3) @(posedge intf.zmc_top_clk);
                    written_data = intf.DUT_sampled_sram_int_mem[addr];

                    //bit_masking
                    mask_handle.randomize();
                    written_data = written_data ^ mask_handle.mask_bit_data;
                    
                    //double bit error injection on random two locations from lsb side to msb side of data
                    intf.sram_int_mem[addr]= written_data  ;
         
         //parity 0//
         //intf.sram_int_mem[31]=  {written_data[39:1],!written_data[0]}  ;
                    
                    // read data from the all locations iteratively from SRAM
                    seq_inst.scenario               =   7   ;
                    seq_inst.sq_zmc_top_addr_bus                 =   addr   ;
                    seq_inst.sq_zmc_top_rd_strobe                =   strobe[j]            ;
                    seq_inst.start(env_inst.agent_inst.sequencer_inst);
           
                    repeat(4) @(posedge intf.zmc_top_clk);
                    
                    

                end
            end
        end
    end

       `uvm_info(get_name(),$sformatf("inside ecc_on_mem_write_read_double_bit_error_detec_test done "),UVM_MEDIUM)
        
        
        phase.drop_objection(this);
        uvm_test_done.set_drain_time(this,50);
    endtask




endclass
