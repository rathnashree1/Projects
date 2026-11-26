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
* File Name : uvm_hw_reg_seq.sv

* Purpose :

* Creation Date : 22-07-2023

* Last Modified : Thu 12 Oct 2023 03:15:52 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

class uvm_reg_hw_rst_seq extends uvm_reg_sequence#(uvm_sequence #(dma_seq_item));

   `uvm_object_utils(uvm_reg_hw_rst_seq)
  
   DMA_block_model regmodel;
   virtual dma_if vif;
  
  //---------------------------------------
  // Constructor 
  //---------------------------------------    
  function new (string name = ""); 
    super.new(name);
    `uvm_info(get_name(),$sformatf("step 2: sequence"),UVM_MEDIUM)
  endfunction
  
  //---------------------------------------
  // Sequence body 
  //---------------------------------------      
  virtual task body();
     uvm_status_e   status;
    uvm_reg_data_t incoming;
    uvm_check_e check=UVM_CHECK;
    bit [31:0]     rdata,rdata_dv,rdata_mv;
    if (starting_phase != null)
      starting_phase.raise_objection(this);
 
    uvm_config_db#(DMA_block_model)::get(uvm_root::get(),"","regmodel_db",regmodel);

//Reset the DUT
    regmodel.register_0.reset();
    rdata_dv = regmodel.register_0.get();
    rdata_mv = regmodel.register_0.get_mirrored_value();
    $display($time,"\t1st reset dv=%0x, mv=%0x",rdata_dv,rdata_mv);

    regmodel.register_0.read(status,rdata);
    rdata_dv = regmodel.register_0.get();
    rdata_mv = regmodel.register_0.get_mirrored_value();
    $display($time,"\t1st read dv=%0x, mv=%0x",rdata_dv,rdata_mv);
   
    //Write method
    regmodel.register_0.write(status,32'h78);
    rdata_dv = regmodel.register_0.get();
    rdata_mv = regmodel.register_0.get_mirrored_value();
     $display($time,"\t1st write dv=%0x, mv=%0x",rdata_dv,rdata_mv);

    regmodel.register_0.reset("SOFT");
    rdata_dv = regmodel.register_0.get();
    rdata_mv = regmodel.register_0.get_mirrored_value();
     $display($time,"\t1st write dv=%0x, mv=%0x",rdata_dv,rdata_mv);

    regmodel.register_0.read(status,rdata);
    rdata_dv = regmodel.register_0.get();
    rdata_mv = regmodel.register_0.get_mirrored_value();
    $display($time,"\tafter read dv=%0x, mv=%0x",rdata_dv,rdata_mv);

    regmodel.register_0.predict(rdata);
    rdata_dv = regmodel.register_0.get();
    rdata_mv = regmodel.register_0.get_mirrored_value();
    $display("after predict dv=%0x, mv=%0x",rdata_dv,rdata_mv);
      
    regmodel.register_0.mirror(status, check);
    rdata_dv = regmodel.register_0.get();
    rdata_mv = regmodel.register_0.get_mirrored_value();
    $display("after mirror dv=%0x, mv=%0x",rdata_dv,rdata_mv);

 /*   regmodel.register_0.write(status, 32'h6743,UVM_BACKDOOR);
    rdata_dv = regmodel.register_0.get();
    rdata_mv = regmodel.register_0.get_mirrored_value();
    $display("after poke dv=%0x, mv=%0x",rdata_dv,rdata_mv);

    
      
    regmodel.register_0.predict(32'h78);
    rdata_dv = regmodel.register_0.get();
    rdata_mv = regmodel.register_0.get_mirrored_value();
    $display("after predict dv=%0d, mv=%0d",rdata_dv,rdata_mv);
    
    regmodel.register_0.mirror(status, UVM_CHECK);
    rdata_dv = regmodel.register_0.get();
    rdata_mv = regmodel.register_0.get_mirrored_value();
    $display("after mirror dv=%0d, mv=%0d",rdata_dv,rdata_mv);

    /*regmodel.reset();
    rdata_dv = regmodel.register_0.get();
    rdata_mv = regmodel.register_0.get_mirrored_value();
    $display("2nd  dv=%0d, mv=%0d",rdata_dv,rdata_mv);*/
        
    if (starting_phase != null)
      starting_phase.drop_objection(this); 
  endtask
endclass
