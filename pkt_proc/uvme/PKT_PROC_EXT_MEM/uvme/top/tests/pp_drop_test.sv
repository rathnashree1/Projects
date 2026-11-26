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
* File Name :       pp_drop_test.sv

* Purpose :         Test packet drop condition

* Creation Date : 20-12-2023

* Last Modified : Thu 16 Mar 2023 06:41:41 PM IST

* Created By :  Rathnasree 


////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

class pp_drop_test extends base_test;
    
    // factory registration for this fifo_write_read_test class 
    `uvm_component_utils(pp_drop_test)

    //Virtual interface instance
    virtual pkt_proc_ext_mem_interface_tb vif;

    //Variable to store random data
    bit [`DATA_WIDTH:0] data; 

     //Variable to store random packet length
    bit [4:0] pkt_len;
    bit [2:0] rand_num;

    // parameterized constructor for this base_test component //
    function new(string name ,uvm_component parent);
        super.new(name,parent);
    endfunction
    
    // build Phase  //
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(!uvm_config_db#(virtual pkt_proc_ext_mem_interface_tb)::get(this, "", "virtual_interface", vif))
            `uvm_fatal("NO_VIF",{"virtual interface must be set for: ",get_full_name(),".intf -> interface instance"})
    endfunction
    
    task run_phase(uvm_phase phase);
        phase.raise_objection(this);

           `uvm_info(get_name(),$sformatf("inside packet drop test start"),UVM_MEDIUM)
       
         //call reset task
            reset();
            seq_inst.start(env_inst.agent_inst.sequencer_inst);
            rand_num = $urandom_range(10,15);
            repeat(10)
            begin
            pkt_len = $urandom_range(1,15);
            $display("packet len random=%0h",pkt_len);
           //call sop_enaable task to enable the sop
                 sop_enable();
                 seq_inst.start(env_inst.agent_inst.sequencer_inst);

           //call sop_disable_data_transfer task to disable sop and transfer the data packets wrt the specified packet length 
                 repeat(pkt_len)@(posedge vif.wr_rd_clock)
                 begin
                     sop_disable_data_transfer();
                     seq_inst.start(env_inst.agent_inst.sequencer_inst);
                 end

           //Enable eop by calling eop_enable task
                 eop_disable();
                 seq_inst.start(env_inst.agent_inst.sequencer_inst);
            end
            
            reset();
            seq_inst.start(env_inst.agent_inst.sequencer_inst);

            `uvm_info(get_name(),$sformatf("inside packet drop test done "),UVM_MEDIUM)
        
        
        phase.drop_objection(this);
        uvm_test_done.set_drain_time(this,1000);
    endtask


task reset();
        seq_inst.scenario               =   1       ;
        seq_inst.seq_pp_rst             =   1'b0    ;
endtask

task sop_enable();
        seq_inst.scenario               =   2       ;
        seq_inst.seq_pp_rst             =   1'b1    ;
        seq_inst.seq_enq_req            =   1'b1    ;
        seq_inst.seq_wr_data            =   32'h0   ;          
        seq_inst.seq_in_sop             =   1'b1    ;
        seq_inst.seq_in_eop             =   1'b0    ;
        seq_inst.seq_deq_req            =   1'b0    ;
        seq_inst.seq_packet_len         =   pkt_len ;
        seq_inst.seq_pp_type            =   2'b00   ;
        seq_inst.seq_pp_prior           =   2'b01   ;
        $display("packet length=%0h",pkt_len);
endtask

task sop_disable_data_transfer();
        data = $urandom();
        seq_inst.scenario = 2;
        seq_inst.seq_in_sop             =   1'b0    ;
        seq_inst.seq_wr_data            =   data    ;
endtask
        
task eop_disable();
         seq_inst.scenario = 2;
         seq_inst.seq_in_eop             =   1'b0    ;

endtask

endclass
