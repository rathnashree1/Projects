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
* File Name : env_dma.sv

* Purpose :RAL model

* Creation Date : 30-06-2023

* Last Modified : Sat 04 Nov 2023 08:00:45 AM IST

* Created By : Rathnashree 

////////////////////////////////////////////////////////////////////////////////////////////////////////////////
*/
//typedef class dma_adapter;
class dma_model_env extends uvm_env;
 
  `uvm_component_utils(dma_model_env)
  //---------------------------------------
  // agent and scoreboard instance
  //---------------------------------------
  dma_agent      dma_agnt;
  
  //---------------------------------------
  // Reg Model and Adapter instance
  //---------------------------------------  
  DMA_block_model  regmodel;   
  dma_adapter   m_adapter;
  uvm_reg_predictor #(dma_seq_item) dma_predictor;

  //--------------------------------------- 
  // constructor
  //---------------------------------------
  function new(string name, uvm_component parent);
    super.new(name, parent);
    `uvm_info(get_name(),$sformatf("environment"),UVM_MEDIUM)
  endfunction : new

  //---------------------------------------
  // build_phase - create the components
  //---------------------------------------
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    dma_agnt = dma_agent::type_id::create("dma_agnt", this);
    dma_predictor = uvm_reg_predictor #(dma_seq_item)::type_id::create("dma_predictor", this);
    m_adapter = dma_adapter::type_id::create("m_adapter", this);
    `rggen_ral_create_block(regmodel,5'h00,this,1)
    uvm_config_db#(DMA_block_model)::get(uvm_root::get(),get_full_name(),"regmodel_db",regmodel);
    regmodel.lock_model();
  endfunction : build_phase
  
  //---------------------------------------
  // connect_phase - connecting regmodel sequencer and adapter with 
  //                             mem agent sequencer and adapter
  //---------------------------------------
  function void connect_phase(uvm_phase phase); 
    regmodel.default_map.set_sequencer(.sequencer(dma_agnt.sequencer), .adapter(m_adapter) );
    regmodel.default_map.set_base_addr('h400);
   // dma_agnt.monitor.mon_ap.connect(dma_predictor.ap);
    //regmodel.default_map.set_auto_predict(1);
    regmodel.add_hdl_path("tbench_top.DUT");
    regmodel.default_map.set_check_on_read(1);
  endfunction : connect_phase

endclass : dma_model_env
