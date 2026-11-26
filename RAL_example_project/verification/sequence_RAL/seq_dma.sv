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
* File Name : seq_dma.sv

* Purpose :

* Creation Date : 01-07-2023

* Last Modified : Mon 03 Apr 2023 02:27:10 AM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

class dma_reg_seq extends uvm_sequence;

  `uvm_object_utils(dma_reg_seq)
  
  DMA_block_model regmodel;
  
  //---------------------------------------
  // Constructor 
  //---------------------------------------    
  function new (string name = ""); 
    super.new(name);
         
  endfunction
  
  //---------------------------------------
  // Sequence body 
  //---------------------------------------      
  task body;  
    uvm_status_e   status;
    uvm_reg_data_t incoming;
    uvm_reg r[$];
    uvm_check_e check=UVM_CHECK;
    bit [31:0]     rdata,rdata_dv,rdata_mv;
    //uvm_config_db#(DMA_block_model)::get(uvm_root::get(),get_full_name(),"regmodel",regmodel); 
    if (starting_phase != null)
      starting_phase.raise_objection(this);
    uvm_config_db#(DMA_block_model)::get(uvm_root::get(),"","regmodel_db",regmodel);
    
    //Write to the Registers
   /* regmodel.register_0.write(status, 32'h1234_5678);
    
    $display("<--- before prediction --->reg_intr value=%0d",regmodel.register_0);

        
    //predictor logic
 /*   regmodel.register_0.predict(32'h5643);
    rdata_dv = regmodel.register_0.get();
    rdata_mv = regmodel.register_0.get_mirrored_value();


    $display("<--- after prediction --->reg_intr value=%0d",rdata_dv);

    //Read from the registers
    regmodel.register_0.mirror(status, check);
    rdata_dv = regmodel.register_0.get();
    rdata_mv = regmodel.register_0.get_mirrored_value();
    $display("after mirror dv=%0x, mv=%0x",rdata_dv,rdata_mv);*/

    /*reg_model.get_registers(r);
        
        foreach(r[i]) begin
         r[i].write(status, 32'd1234, .parent(this));
        // check_regs();
        end

*/
    regmodel.register_0.poke(status,32'h10011001);
    rdata_dv = regmodel.register_0.get();
    rdata_mv = regmodel.register_0.get_mirrored_value();
    $display("after poke dv=%0x, mv=%0x",rdata_dv,rdata_mv);
    
  /*  regmodel.register_0.read(status, rdata);
  rdata_dv = regmodel.register_0.get();
  rdata_mv = regmodel.register_0.get_mirrored_value();
  $display("after poke dv=%0x, mv=%0x",rdata_dv,rdata_mv);*/

    if (starting_phase != null)
      starting_phase.drop_objection(this);  
    
  endtask
endclass
