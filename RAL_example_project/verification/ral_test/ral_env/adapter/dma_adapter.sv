class dma_adapter extends uvm_reg_adapter;
  `uvm_object_utils (dma_adapter)

  //---------------------------------------
  // Constructor 
  //--------------------------------------- 
  function new (string name = "dma_adapter");
      super.new (name);
    `uvm_info(get_name(),$sformatf("adapter"),UVM_MEDIUM)      
   endfunction
  
  //---------------------------------------
  // reg2bus method 
  //--------------------------------------- 
  function uvm_sequence_item reg2bus(const ref uvm_reg_bus_op rw);
    dma_seq_item tx;    
    tx = dma_seq_item::type_id::create("tx");
    
    tx.pwrite = (rw.kind == UVM_WRITE);
    tx.paddr  = rw.addr;
    if (tx.pwrite)  tx.pwdata = rw.data;
    if (!tx.pwrite) tx.prdata = rw.data;

    return tx;
    tx.print();
    $display("inside reg2bus");
  endfunction

  //---------------------------------------
  // bus2reg method 
  //--------------------------------------- 
  function void bus2reg(uvm_sequence_item bus_item, ref uvm_reg_bus_op rw);
    dma_seq_item tx;
    
    assert( $cast(tx, bus_item) )
      else `uvm_fatal("", "A bad thing has just happened in my_adapter")

    rw.kind = tx.pwrite ? UVM_WRITE : UVM_READ;
    //$display("read or write=%s",rw.kind);
    rw.addr = tx.paddr;
    rw.data = tx.prdata;

    rw.status = UVM_IS_OK;
  endfunction
endclass
