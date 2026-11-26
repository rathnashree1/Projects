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
* File Name : riscv_env.sv

* Purpose : enviornment for special counter uvm tb

* Creation Date : 30-03-2023

* Last Modified : Fri 05 May 2023 12:25:37 PM IST

* Created By :  Sharon
*/




class riscv_env extends uvm_env;

//factory registration
    `uvm_component_utils(riscv_env)

     //TLM FIFO IMPLEMENTATION
     uvm_tlm_fifo #(seq_item_ldst) m_tlm_fifo_ldst; 
     int m_num_tx_ldst;

     uvm_tlm_fifo #(decode_seq_item) m_tlm_fifo; 
     int m_num_tx;


//inst_gen_agent instantiation
    im_agent            agent_im;

//data mem agent instantiation
    agent_dm            dm_agent;

//Class riscv_agent instantiation
    riscv_agent         agent_i;


//Debug agent
    agent_debug         agent_di;

//Interrupt agent
    agent_interrupt     agent_int_i;

//Decode output stage agent
    agent_decode_out    agent_decode_inst;

//Memory output stage agent
    agent_ldst_out      agent_ldst_inst;


//riscv_sb instantiation
    ldst_out_sb  ldst_sb_i;


 decode_scoreboard  dcd_sb; 

//PC monitor agent
    agent_pc     agent_pc_inst;



    scoreboard_wb_out   sb_wb_out_inst;

//Construction
    function new(string name = "riscv_env", uvm_component parent);
        super.new(name, parent);
    endfunction

//Build phase
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        agent_im = im_agent::type_id::create("agent_im",this);
        dm_agent = agent_dm::type_id::create("dm_agent",this);
        agent_i = riscv_agent::type_id::create("agent_i",this);
        agent_di = agent_debug::type_id::create("agent_di",this);
        agent_int_i = agent_interrupt::type_id::create("agent_int_i",this);
 //       agent_decode_inst = agent_decode_out::type_id::create("agent_decode_inst",this);
 //       agent_ldst_inst = agent_ldst_out::type_id::create("agent_ldst_inst",this);
        
 //       //coverage 
 //       ldst_sb_i = ldst_out_sb::type_id::create("ldst_sb_i",this);
 //       std::randomize(m_num_tx_ldst) with {m_num_tx_ldst inside {[65530:65535]};};
 //       ldst_out_monitor::m_num_tx_mon = m_num_tx_ldst;
 //       ldst_sb_i.m_num_tx = m_num_tx_ldst;
 //       m_tlm_fifo_ldst = new("m_tlm_fifo_ldst", this,2);


 //   agent_pc_inst = agent_pc::type_id::create("agent_pc_inst",this);  
 //       dcd_sb = decode_scoreboard::type_id::create("dcd_sb",this);
 //       std::randomize(m_num_tx) with {m_num_tx inside {[65530:65585]};};
 //        decode_mon::m_num_tx_mon = m_num_tx; 
 //         dcd_sb.m_num_tx = m_num_tx;
 //         m_tlm_fifo = new("m_tlm_fifo", this,2);




    endfunction

//connect phase
    virtual function void connect_phase (uvm_phase phase);
        super.connect_phase(phase);
        
	  //  agent_ldst_inst.monitor_inst.mon_cont.connect(m_tlm_fifo_ldst.put_export);
      //  ldst_sb_i.ldst_out_sb_con1.connect(m_tlm_fifo_ldst.get_export);

      //   agent_decode_inst.dcd_mon.mon_cont.connect(m_tlm_fifo.put_export);
      //   dcd_sb.dcd_out_sb.connect(m_tlm_fifo.get_export); 


    
    endfunction


endclass



