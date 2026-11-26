class cmu_coverage extends uvm_subscriber #(cmu_seq_item);
    `uvm_component_utils(cmu_coverage)

    
    cmu_seq_item seq_item_inst;   


         

    covergroup cmu_cov;                                                                      

    //coverpoints
        endgroup


                               
  

   function new(string name = "coverage",uvm_component parent);
        super.new(name,parent);
        cmu_cov = new();
   endfunction




 virtual function void write(cmu_seq_item t);
        seq_item_inst = new();
        $cast(seq_item_inst,t);

        cmu_cov.sample();
   endfunction

endclass

