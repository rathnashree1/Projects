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
* File Name : uvm_hw_rst_test.sv

* Purpose :

* Creation Date : 22-07-2023

* Last Modified : Wed 26 Jul 2023 01:13:29 PM IST

* Created By :  

///////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

class uvm_hw_reg_rst_test extends dma_model_base_test;

  `uvm_component_utils(uvm_hw_reg_rst_test)
  
  //---------------------------------------
  // sequence instance 
  //--------------------------------------- 
  uvm_reg_hw_rst_seq seq;
  DMA_block_model regmodel;
  
  
  //---------------------------------------
  // constructor
  //---------------------------------------
  function new(string name = "uvm_hw_rst_test",uvm_component parent=null);
    super.new(name,parent);
  endfunction : new

  //---------------------------------------
  // build_phase
  //---------------------------------------
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    
    // Create the sequence
    seq = uvm_reg_hw_rst_seq::type_id::create("seq");

    //Create register block
    `rggen_ral_create_block(regmodel,5'h00,this,1)
    `uvm_info(get_name(),$sformatf("Hardware reset test"),UVM_MEDIUM)

    //Database 
    uvm_config_db #(DMA_block_model)::set(uvm_root::get(),"*","regmodel_db",regmodel);
  endfunction : build_phase
  
  //---------------------------------------
  // run_phase - starting the test
  //---------------------------------------
  task run_phase(uvm_phase phase);
    
    phase.raise_objection(this);
      //Setting sequence in seq
       if ( !seq.randomize() ) `uvm_error("", "Randomize failed")
      //Setting sequence in reg_seq
      seq.regmodel       = env.regmodel;
      seq.starting_phase = phase;
      seq.start(env.dma_agnt.sequencer);
          
    //set a drain-time for the environment if desired
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this, 50);
  endtask : run_phase
  
endclass : uvm_hw_reg_rst_test
