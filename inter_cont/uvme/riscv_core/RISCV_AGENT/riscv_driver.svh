/***********************************************************
File name   : riscv_driver.svh
Description : driver class to drive reset and
              data on to data_bus from/to data memory 
***********************************************************/

class riscv_driver extends uvm_driver #(riscv_txn);

  `uvm_component_utils(riscv_driver)

//  memory r_config = new();  
  riscv_config  r_config;
  riscv_txn  txn;
  virtual riscv_interface  vif;
  int  req_count=0, executed_instructions_count=0;
  int unsigned  fin,fin1;
  logic [63:0] mem_read_addr;


  extern function new(string name="riscv_driver",uvm_component parent=null);
  extern function void build_phase(uvm_phase phase);
  extern task reset_phase(uvm_phase phase);  // to reset RTL 
  extern task main_phase(uvm_phase phase);   

  extern task drive_seq();
  extern task data_memory_write();           //  data memory write
  extern task data_memory_read();            //  data memory read

  extern task inst_memory_write();           //  data memory write
  extern task inst_memory_read();            //  data memory read

endclass : riscv_driver

function riscv_driver::new(string name="riscv_driver",uvm_component parent=null);
  super.new(name,parent);
endfunction : new

function void riscv_driver::build_phase(uvm_phase phase);
  super.build_phase(phase);
 
  if(!uvm_config_db#(virtual riscv_interface)::get(this,"","riscv_intf",vif))
    `uvm_fatal("NO VIRTUAL INTERFACE",{"VIRTUAL INTERFACE MUST BE SET FOR :",get_full_name,".vif"});
  
  if(!uvm_config_db#(riscv_config)::get(null,"uvm_test_top.env","CONFIGURATION",r_config))
    `uvm_fatal("NO CONFIGURATION",{"configuration instance must be set for: ",get_full_name(),".r_config"});

endfunction : build_phase

task riscv_driver::reset_phase(uvm_phase phase);
  phase.raise_objection(this);
  vif.riscv_rst = 1'b1;
//  repeat($urandom_range(2,5)) @(posedge vif.riscv_clk);
  @(negedge vif.riscv_clk)
  vif.riscv_rst = 1'b0;
  repeat($urandom_range(2,5)) @(negedge vif.riscv_clk);
  vif.riscv_rst = 1'b1;
  phase.drop_objection(this);
endtask : reset_phase

task riscv_driver::main_phase(uvm_phase phase);
  fork
 //   drive_seq();
    data_memory_write();
    data_memory_read();
    inst_memory_write();
    inst_memory_read();
  join

endtask : main_phase

task riscv_driver::drive_seq();
  begin
//      seq_item_port.get_next_item(txn);
//      repeat(10) @(posedge vif.riscv_clk);
//      seq_item_port.item_done();
  end  
endtask : drive_seq
 
task riscv_driver::data_memory_write();
  forever
  begin
    @(posedge vif.riscv_clk iff (vif.riscv_rst == 1'b1 && vif.mem_wr_en))
    begin
      if(vif.mem_byte_en == 8'b0000_0001)
      begin
        r_config.data_memory[vif.mem_wr_addr] = vif.mem_wr_data[7:0];
      end
      if(vif.mem_byte_en == 8'b0000_0011)
      begin
        r_config.data_memory[vif.mem_wr_addr] = vif.mem_wr_data[7:0];
        r_config.data_memory[vif.mem_wr_addr+1] = vif.mem_wr_data[15:8];
      end
      if(vif.mem_byte_en == 8'b0000_1111)
      begin
        r_config.data_memory[vif.mem_wr_addr] = vif.mem_wr_data[7:0];
        r_config.data_memory[vif.mem_wr_addr+1] = vif.mem_wr_data[15:8];
        r_config.data_memory[vif.mem_wr_addr+2] = vif.mem_wr_data[23:16];
        r_config.data_memory[vif.mem_wr_addr+3] = vif.mem_wr_data[31:24];
      end
      if(vif.mem_byte_en == 8'b1111_1111)
      begin
        r_config.data_memory[vif.mem_wr_addr] = vif.mem_wr_data[7:0];
        r_config.data_memory[vif.mem_wr_addr+1] = vif.mem_wr_data[15:8];
        r_config.data_memory[vif.mem_wr_addr+2] = vif.mem_wr_data[23:16];
        r_config.data_memory[vif.mem_wr_addr+3] = vif.mem_wr_data[31:24];
    	r_config.data_memory[vif.mem_wr_addr+4] = vif.mem_wr_data[39:32];
	    r_config.data_memory[vif.mem_wr_addr+5] = vif.mem_wr_data[47:40];
	    r_config.data_memory[vif.mem_wr_addr+6] = vif.mem_wr_data[55:48];
	    r_config.data_memory[vif.mem_wr_addr+7] = vif.mem_wr_data[63:56];
      end
    end
`uvm_info("RTL : MEM_WRITE",$sformatf("write_address %0h data = %0h  byte_en = %0h",vif.mem_wr_addr,
                                         {r_config.data_memory[vif.mem_wr_addr+7],r_config.data_memory[vif.mem_wr_addr+6],
                                          r_config.data_memory[vif.mem_wr_addr+5],r_config.data_memory[vif.mem_wr_addr+4],
                                          r_config.data_memory[vif.mem_wr_addr+3],r_config.data_memory[vif.mem_wr_addr+2],
                                          r_config.data_memory[vif.mem_wr_addr+1],r_config.data_memory[vif.mem_wr_addr]},vif.mem_byte_en),UVM_HIGH)
  end
    
endtask : data_memory_write

task riscv_driver::data_memory_read();
  forever
  begin
    @(posedge vif.riscv_clk iff (vif.riscv_rst == 1'b1 && vif.mem_rd_en))
    begin
      mem_read_addr = {vif.mem_rd_addr[63:3], 3'b000};      
      for(int i=0;i<8;i++)
      vif.mem_rd_data[(i*8)+:8] = r_config.data_memory[(mem_read_addr+i)];
    end
    `uvm_info("RTL : MEM_READ",$sformatf("read_address %0h data = %0h",vif.mem_rd_addr,{r_config.data_memory[vif.mem_rd_addr+7],
                                                  r_config.data_memory[vif.mem_rd_addr+6],r_config.data_memory[vif.mem_rd_addr+5],
                                                  r_config.data_memory[vif.mem_rd_addr+4],r_config.data_memory[vif.mem_rd_addr+3],
                                                  r_config.data_memory[vif.mem_rd_addr+2],r_config.data_memory[vif.mem_rd_addr+1],
                                                  r_config.data_memory[vif.mem_rd_addr]}),UVM_HIGH)
    end
endtask : data_memory_read



task riscv_driver::inst_memory_write();
 forever
  begin
    @(posedge vif.riscv_clk iff (vif.riscv_rst == 1'b1 && vif.inst_mem_wr_en))
    begin
    if(vif.inst_mem_strobe == 8'b0000_0001)
      begin
        r_config.instr_memory[vif.inst_mem_addr] = vif.inst_mem_wr_data[7:0];
      end
      if(vif.inst_mem_strobe == 8'b0000_0011)
      begin
        r_config.instr_memory[vif.inst_mem_addr] = vif.inst_mem_wr_data[7:0];
        r_config.instr_memory[vif.inst_mem_addr+1] = vif.inst_mem_wr_data[15:8];
      end
      if(vif.inst_mem_strobe == 8'b0000_1111)
      begin

        r_config.instr_memory[vif.inst_mem_addr] = vif.inst_mem_wr_data[7:0];
        r_config.instr_memory[vif.inst_mem_addr+1] = vif.inst_mem_wr_data[15:8];
        r_config.instr_memory[vif.inst_mem_addr+2] = vif.inst_mem_wr_data[23:16];
        r_config.instr_memory[vif.inst_mem_addr+3] = vif.inst_mem_wr_data[31:24];
      end
      
    if(vif.inst_mem_strobe == 8'b1111_1111)
      begin
        r_config.instr_memory[vif.inst_mem_addr] = vif.inst_mem_wr_data[7:0];
        r_config.instr_memory[vif.inst_mem_addr+1] = vif.inst_mem_wr_data[15:8];
        r_config.instr_memory[vif.inst_mem_addr+2] = vif.inst_mem_wr_data[23:16];
        r_config.instr_memory[vif.inst_mem_addr+3] = vif.inst_mem_wr_data[31:24];
    	r_config.instr_memory[vif.inst_mem_addr+4] = vif.inst_mem_wr_data[39:32];
	    r_config.instr_memory[vif.inst_mem_addr+5] = vif.inst_mem_wr_data[47:40];
	    r_config.instr_memory[vif.inst_mem_addr+6] = vif.inst_mem_wr_data[55:48];
	    r_config.instr_memory[vif.inst_mem_addr+7] = vif.inst_mem_wr_data[63:56];
   $display("RTL : MEM_READ DHeerread_address %0h data = %0h",vif.inst_mem_addr,{r_config.instr_memory[vif.inst_mem_addr+7],r_config.instr_memory[vif.inst_mem_addr+6],r_config.instr_memory[vif.inst_mem_addr+5],r_config.instr_memory[vif.inst_mem_addr+4],r_config.instr_memory[vif.inst_mem_addr+3],r_config.instr_memory[vif.inst_mem_addr+2],r_config.instr_memory[vif.inst_mem_addr+1],r_config.instr_memory[vif.inst_mem_addr]});
      end
  end
  end
endtask : inst_memory_write



task riscv_driver::inst_memory_read();
 
 forever
  begin
    @(posedge vif.riscv_clk iff (vif.riscv_rst == 1'b1 && vif.inst_mem_rd_en))
    begin
      for(int i=0;i<8;i++)
      vif.inst_mem_rd_data[(i*8)+:8] = r_config.instr_memory[(vif.inst_mem_addr+i)];
    end
    `uvm_info("RTL : MEM_READ",$sformatf("read_address %0h data = %0h",vif.inst_mem_addr,{r_config.instr_memory[vif.inst_mem_addr+3],
                                                  r_config.instr_memory[vif.inst_mem_addr+2],r_config.instr_memory[vif.inst_mem_addr+1],
                                                  r_config.instr_memory[vif.inst_mem_addr]}),UVM_HIGH)

   //$display("RTL : MEM_READ DHeerread_address %0h data = %0h",vif.inst_mem_addr,{r_config.instr_memory[vif.inst_mem_addr+3],r_config.instr_memory[vif.inst_mem_addr+2],r_config.instr_memory[vif.inst_mem_addr+1],r_config.instr_memory[vif.inst_mem_addr]});
 end

endtask : inst_memory_read
