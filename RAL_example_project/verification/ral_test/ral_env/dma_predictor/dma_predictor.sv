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
* File Name : dma_predictor.sv

* Purpose :

* Creation Date : 24-07-2023

* Last Modified : Mon 24 Jul 2023 08:11:10 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

class dma_predictor extends uvm_reg_predictor;

  `uvm_component_utils(dma_predictor)
  uvm_analysis_imp#(dma_seq_item,
                    uvm_reg_predictor#(dma_seq_item)) ap;

  DMA_block_model regmodel;
  function new(string name = "dma_predictor");
    super.new(name);
    
// Instantiate the analysis port
    ap = new("ap");

    // Register the analysis port
   // register_analysis_port(ap);

  endfunction

  virtual function void predict(DMA_block_model regmodel, uvm_reg_addr_t addr, bit [31:0] value);
    // Update the mirrored register value
    regmodel.mirrored[addr] = value;
  endfunction

   virtual task write(uvm_reg_item item);
    // Check if the address is in the range of the predictor
    if (item.addr >= regmodel.base_addr && item.addr <= regmodel.base_addr + regmodel.size) begin
      // Update the mirrored register value
      regmodel.mirrored[item.addr] = item.data;

      // Send the updated value to the analysis port
      ap.write(regmodel.mirrored[item.addr]);
    end
  endtask

endclass
