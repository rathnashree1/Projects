/********************************************************************
File name   : riscv_monitor.svh
Description : to monitor input instruction, output instruction,
              pc value, alu output, register and memory write data	
**********************************************************************/

class riscv_monitor extends uvm_monitor;

  `uvm_component_utils(riscv_monitor)
  
  //  interface
  virtual riscv_interface vif;
  riscv_txn  in_txn, out_txn, pc_txn, alu_txn, reg_wr_txn, mem_wr_txn , csr_reg_txn, interrupt_txn, zic_txn;
  logic mul_op = 0;
  logic stall = 0;
  //  analysis port declaration 
  uvm_analysis_port #(riscv_txn)  alu_out_port;
  uvm_analysis_port #(riscv_txn)  probe_instr_port;
  uvm_analysis_port #(riscv_txn)  probe_pc_port;
  uvm_analysis_port #(riscv_txn)  probe_reg_port;
  uvm_analysis_port #(riscv_txn)  probe_mem_port;
  uvm_analysis_port #(riscv_txn)  probe_csr_port;
  uvm_analysis_port #(riscv_txn)  probe_interrupt_port;
  uvm_analysis_port #(riscv_txn)  probe_zic_port;



  extern function new(string name="riscv_monitor",uvm_component parent=null);
  extern function void build_phase(uvm_phase phase);
  extern task main_phase(uvm_phase phase);
  extern task sample_alu_out();
  extern task sample_pc_value();
  extern task sample_out_instr();
  extern task sample_reg_wr_data();
  extern task sample_mem_wr_data();
  extern task sample_csr_reg_data();
  extern task sample_interrupt_data();
  extern task sample_zic_data();


endclass : riscv_monitor

function riscv_monitor::new(string name="riscv_monitor",uvm_component parent=null);
  super.new(name,parent);
  alu_out_port=new("alu_out_port",this);
  probe_pc_port=new("probe_pc_port",this);
  probe_instr_port=new("probe_instr_port",this);
  probe_reg_port=new("probe_reg_port",this);
  probe_mem_port=new("probe_mem_port",this);
  probe_csr_port=new("probe_csr_port",this);
  probe_interrupt_port = new("probe_interrupt_port", this);
  probe_zic_port = new("probe_zic_port", this);
endfunction: new

function void riscv_monitor::build_phase(uvm_phase phase);

  super.build_phase(phase);
  if(!uvm_config_db#(virtual riscv_interface)::get(this,"","riscv_intf",vif))
    `uvm_fatal("NO VIRTUAL INTERFACE",{"VIRTUAL INTERFACE MUST BE SET FOR :",get_full_name,".vif"});

endfunction : build_phase

task riscv_monitor::main_phase(uvm_phase phase);
  fork
    sample_pc_value();
    sample_alu_out();
    sample_out_instr();
    sample_reg_wr_data();
    sample_mem_wr_data();
    sample_csr_reg_data();
    sample_interrupt_data();
    sample_zic_data();
  join


endtask : main_phase

//  sampling pc value
task riscv_monitor::sample_pc_value();
  forever
 begin
    @(negedge vif.riscv_clk iff (vif.riscv_rst == 1'b1 && vif.inst_read_en ==1'b1))
    fork
      begin
       repeat(1)@(negedge vif.riscv_clk);
        pc_txn = riscv_txn::type_id::create("pc_txn");
        pc_txn.program_counter =  vif.PC;
	    pc_txn.stall_pipeline  =  vif.stall_pipeline;
        probe_pc_port.write(pc_txn);
      end
    join_none
  end
endtask

// sampling out instruction
task riscv_monitor::sample_out_instr();
  forever
  begin
    @(negedge vif.riscv_clk iff (vif.riscv_rst == 1'b1 && vif.decode_valid ==1'b1))
    out_txn = riscv_txn::type_id::create("out_txn");
    fork
      begin
       // repeat(1)@(negedge vif.riscv_clk);
        out_txn.OUT_instruction =  vif.OUT_instruction;
        out_txn.stall_pipeline  =  vif.stall_en;
        probe_instr_port.write(out_txn);
      end
    join_none
  end
endtask : sample_out_instr

//  sampling alu output
//task riscv_monitor::sample_alu_out();
//    forever
//    begin
//      @(negedge vif.riscv_clk iff (vif.riscv_rst == 1'b1 && vif.inst_rd))
//      alu_txn = riscv_txn::type_id::create("alu_txn");
//      fork
//        begin
//          repeat(4)@(negedge vif.riscv_clk);
//          alu_txn.alu_out        =  vif.alu_out;
//          alu_txn.carry          =  vif.carry;
//          alu_txn.zero           =  vif.zero;
//          alu_txn.stall_pipeline =  vif.stall_pipeline;
//	      alu_out_port.write(alu_txn);
//          `uvm_info("RISCV_MONITOR : OUTPUT_PACKET_SAMPLED ",$sformatf("alu_out = 0x%0h carry = %b zero = %b",alu_txn.alu_out,alu_txn.carry,alu_txn.zero),UVM_LOW)
//        end
//      join_none
//    end
//
//endtask : sample_alu_out
task riscv_monitor::sample_alu_out();
    forever
    begin
      @(negedge vif.riscv_clk iff (vif.riscv_rst == 1'b1 && vif.inst_rd)) begin
      alu_txn = riscv_txn::type_id::create("alu_txn");
      fork
      if(vif.alu_en>0 && !(vif.stall_pipeline && !vif.stall_en) && !vif.stall_pipeline ) begin
          if(vif.div_en && !stall && !vif.stall_pipeline) begin
            stall = 1;
            repeat(2)@(negedge vif.riscv_clk);
            while(vif.div_busy>0) @ (negedge vif.riscv_clk);
            stall = 0;
          end
          else if(vif.rem_en && !stall && !vif.stall_pipeline) begin
            stall = 1;
            repeat(2)@(negedge vif.riscv_clk);
            while(vif.rem_busy>0) @ (negedge vif.riscv_clk);
            stall = 0;
          end
          else if(vif.mul_en && !stall && !vif.stall_pipeline) begin
            stall = 1;
            repeat(1)@(negedge vif.riscv_clk);
            stall = 0;
          end 
          if(!stall)begin
          repeat(1)@(negedge vif.riscv_clk);
          alu_txn.alu_out        =  vif.alu_out;
          alu_txn.carry          =  vif.carry;
          alu_txn.zero           =  vif.zero;
	      alu_out_port.write(alu_txn);
          end
         `uvm_info("RISCV_MONITOR : OUTPUT_PACKET_SAMPLED ",$sformatf("alu_out = 0x%0h carry = %b zero = %b",alu_txn.alu_out,alu_txn.carry,alu_txn.zero),UVM_DEBUG)
      end
      else begin
        repeat(1)@(negedge vif.riscv_clk);
      end
     join_none
      end
    end

endtask : sample_alu_out


  

// sampling register_file write data and address
task riscv_monitor::sample_reg_wr_data();
 forever
  begin
    @(negedge vif.riscv_clk iff (vif.riscv_rst == 1'b1 && vif.reg_wr_en)) begin
    reg_wr_txn = riscv_txn::type_id::create("reg_wr_txn");    
      reg_wr_txn.reg_wr_data =  vif.reg_wr_data;
      reg_wr_txn.reg_wr_addr =  vif.reg_wr_addr;
      probe_reg_port.write(reg_wr_txn);
 //    `uvm_info("RISCV_MONITOR : OUTPUT_PACKET_SAMPLED ",$sformatf("addr = 0x%0d data = 0x%0h",reg_wr_txn.reg_wr_addr,reg_wr_txn.reg_wr_data),UVM_LOW)
    end
  end
endtask : sample_reg_wr_data


//  sampling memory write data and address
task riscv_monitor::sample_mem_wr_data();
 forever
  begin
    @(negedge vif.riscv_clk iff (vif.riscv_rst == 1'b1 && vif.mem_wr_en)) begin
    mem_wr_txn = riscv_txn::type_id::create("mem_wr_txn");    
      mem_wr_txn.mem_wr_addr =  vif.mem_wr_addr;
      mem_wr_txn.mem_wr_data =  vif.mem_wr_data;
      mem_wr_txn.mem_byte_en =  vif.mem_byte_en;
      probe_mem_port.write(mem_wr_txn);
    end
  end
endtask : sample_mem_wr_data


//  sampling zic signals & data
task riscv_monitor::sample_zic_data();
forever
begin
 @(negedge vif.riscv_clk iff (vif.riscv_rst == 1'b1) && (vif.ext_int0_i  ||  vif.ext_int1_i  ||	vif.ext_int2_i  ||   vif.ext_int3_i  ||  vif.ext_int4_i  ||   vif.ext_int5_i  ||				          
	   vif.ext_int6_i  ||  vif.ext_int7_i  ||	vif.ext_int8_i  || vif.ext_int9_i  ||  vif.ext_int10_i ||	vif.ext_int11_i  ||				            
	   vif.ext_int12_i  || vif.ext_int13_i  ||	 vif.ext_int14_i  ||vif.ext_int15_i  || vif.ext_int16_i  ||	 vif.ext_int17_i  ||				            
	   vif.ext_int18_i  ||	vif.ext_int19_i  ||	 vif.ext_int20_i  || vif.ext_int21_i  ||	vif.ext_int22_i  ||  vif.ext_int23_i  ||				            
	   vif.ext_int24_i  ||  vif.ext_int25_i  ||  vif.ext_int26_i  || vif.ext_int27_i  ||	 vif.ext_int28_i || vif.ext_int29_i  ||				            
	   vif.ext_int30_i  ||	vif.ext_int31_i  ||	 vif.ext_int32_i  ||vif.ext_int33_i  ||	 vif.ext_int34_i ||  vif.ext_int35_i  ||				            
	   vif.ext_int36_i  ||	 vif.ext_int37_i || vif.ext_int38_i  ||	  vif.ext_int39_i  ||	vif.ext_int40_i  ||	 vif.ext_int41_i  ||				           
	   vif.ext_int42_i  ||	vif.ext_int43_i  ||	 vif.ext_int44_i  ||vif.ext_int45_i  ||	vif.ext_int46_i  ||	
       vif.zic_eoi_valid || vif.zic_ack_read_valid_en || vif.interrupt_valid ))
    zic_txn = riscv_txn::type_id::create("zic_txn");    
    begin 
	   zic_txn.ext_int0_i			      = vif.ext_int0_i;				   
	   zic_txn.ext_int1_i			      = vif.ext_int1_i;				         
	   zic_txn.ext_int2_i			      = vif.ext_int2_i;				       
	   zic_txn.ext_int3_i			      = vif.ext_int3_i;				     
	   zic_txn.ext_int4_i			      = vif.ext_int4_i;				          
	   zic_txn.ext_int5_i			      = vif.ext_int5_i;				          
	   zic_txn.ext_int6_i			      = vif.ext_int6_i;				             
	   zic_txn.ext_int7_i			      = vif.ext_int7_i;				             
	   zic_txn.ext_int8_i			      = vif.ext_int8_i;				            
	   zic_txn.ext_int9_i			      = vif.ext_int9_i;				            
	   zic_txn.ext_int10_i			      = vif.ext_int10_i;				            
	   zic_txn.ext_int11_i			      = vif.ext_int11_i;				            
	   zic_txn.ext_int12_i			      = vif.ext_int12_i;				            
	   zic_txn.ext_int13_i			      = vif.ext_int13_i;				            
	   zic_txn.ext_int14_i			      = vif.ext_int14_i;				            
	   zic_txn.ext_int15_i			      = vif.ext_int15_i;				            
	   zic_txn.ext_int16_i			      = vif.ext_int16_i;				            
	   zic_txn.ext_int17_i			      = vif.ext_int17_i;				            
	   zic_txn.ext_int18_i			      = vif.ext_int18_i;				            
	   zic_txn.ext_int19_i			      = vif.ext_int19_i;				            
	   zic_txn.ext_int20_i			      = vif.ext_int20_i;				            
	   zic_txn.ext_int21_i			      = vif.ext_int21_i;				            
	   zic_txn.ext_int22_i			      = vif.ext_int22_i;				            
	   zic_txn.ext_int23_i			      = vif.ext_int23_i;				            
	   zic_txn.ext_int24_i			      = vif.ext_int24_i;				            
	   zic_txn.ext_int25_i			      = vif.ext_int25_i;				            
	   zic_txn.ext_int26_i			      = vif.ext_int26_i;				            
	   zic_txn.ext_int27_i			      = vif.ext_int27_i;				            
	   zic_txn.ext_int28_i			      = vif.ext_int28_i;				            
	   zic_txn.ext_int29_i			      = vif.ext_int29_i;				            
	   zic_txn.ext_int30_i			      = vif.ext_int30_i;				            
	   zic_txn.ext_int31_i			      = vif.ext_int31_i;				            
	   zic_txn.ext_int32_i			      = vif.ext_int32_i;				            
	   zic_txn.ext_int33_i			      = vif.ext_int33_i;				            
	   zic_txn.ext_int34_i			      = vif.ext_int34_i;				            
	   zic_txn.ext_int35_i			      = vif.ext_int35_i;				            
	   zic_txn.ext_int36_i			      = vif.ext_int36_i;				            
	   zic_txn.ext_int37_i			      = vif.ext_int37_i;				            
	   zic_txn.ext_int38_i			      = vif.ext_int38_i;				           
	   zic_txn.ext_int39_i			      = vif.ext_int39_i;				           
	   zic_txn.ext_int40_i			      = vif.ext_int40_i;				           
	   zic_txn.ext_int41_i			      = vif.ext_int41_i;				           
	   zic_txn.ext_int42_i			      = vif.ext_int42_i;				           
	   zic_txn.ext_int43_i			      = vif.ext_int43_i;				           
	   zic_txn.ext_int44_i			      = vif.ext_int44_i;				           
	   zic_txn.ext_int45_i			      = vif.ext_int45_i;				           
	   zic_txn.ext_int46_i			      = vif.ext_int46_i;				           
       zic_txn.zic_mmr_write_en	          = vif.zic_mmr_write_en;  	        
       zic_txn.zic_mmr_write_addr	      = vif.zic_mmr_write_addr;	      
       zic_txn.zic_mmr_write_data	      = vif.zic_mmr_write_data;	     
       zic_txn.zic_mmr_read_en	          = vif.zic_mmr_read_en;		       
       zic_txn.zic_mmr_read_addr	      = vif.zic_mmr_read_addr; 	        
	   zic_txn.zic_eoi_valid		      = vif.zic_eoi_valid; 		      
	   zic_txn.zic_mmr_eoi_id		      = vif.zic_mmr_eoi_id_o;			                   
	   zic_txn.global_int_enable_bit      = vif.global_int_enable_bit;            
	   zic_txn.global_int_enable_valid    = vif.global_int_enable_valid;   
       zic_txn.zic_mmr_read_data          = vif.zic_mmr_read_data;
	   zic_txn.zic_ack_read_valid_en      = vif.zic_ack_read_valid_en;	       
       zic_txn.zic_mmr_ack_id             = vif.zic_mmr_ack_id;
       zic_txn.interrupt_valid            = vif.interrupt_valid;
       zic_txn.highest_pending_lvl_pr     = vif.highest_pending_lvl_pr;
       zic_txn.interrupt_active_level_priority  = vif.interrupt_active_level_priority; 		
     
      probe_zic_port.write(zic_txn);

    end
  end
endtask : sample_zic_data



//  sampling interrupt , exception signals & data
task riscv_monitor::sample_interrupt_data();
forever
begin
 @(negedge vif.riscv_clk iff (vif.riscv_rst == 1'b1 && ( vif.interrupt_valid  ||vif.mie_clear || vif.exception_valid || vif.mret_valid_i || vif.mie_set)))
    interrupt_txn = riscv_txn::type_id::create("interrupt_txn");    
    begin 
      interrupt_txn.interrupt_valid                 = vif.interrupt_valid                ;
      interrupt_txn.exception_valid                 = vif.exception_valid                ;
      interrupt_txn.csr_addr                        = vif.csr_addr                       ;
      interrupt_txn.mie_set                         = vif.mie_set                        ;
      interrupt_txn.mie_clear                       = vif.mie_clear                      ;
      interrupt_txn.zic_mmr_ack_id                  = vif.zic_mmr_ack_id                 ;
      interrupt_txn.zic_mmr_eoi_id                  = vif.zic_mmr_eoi_id_o               ;
      interrupt_txn.exception_code                  = vif.exception_code                 ;
      interrupt_txn.ld_sd_misalign_valid            = vif.ld_sd_misalign_valid           ;
      interrupt_txn.ld_sd_misalign_addr             = vif.ld_sd_misalign_addr            ;
      interrupt_txn.instr_misalign_valid            = vif.instr_misalign_valid           ;
      interrupt_txn.instr_misalign_addr             = vif.instr_misalign_addr            ;
      interrupt_txn.invalid_instr_valid             = vif.invalid_instr_valid            ;
      interrupt_txn.csr_mepc                        = vif.csr_mepc                       ;
      interrupt_txn.csr_mepc_write_valid            = vif.csr_mepc_write_valid           ;
      interrupt_txn.csr_read_data                   = vif.csr_read_data                  ;	
      interrupt_txn.mstatus_mie                     = vif.csr_mstatus_mie_i              ;
      interrupt_txn.csr_mtvec                       = vif.csr_mtvec                      ;
      interrupt_txn.csr_mcause                      = vif.csr_mcause                     ;
      interrupt_txn.interrupt_active_level_priority = vif.interrupt_active_level_priority;
      interrupt_txn.mret_valid                      = vif.mret_valid_i;

      probe_interrupt_port.write(interrupt_txn);

    end
  end
endtask : sample_interrupt_data


//  sampling CSR : read and write data
task riscv_monitor::sample_csr_reg_data();
 forever
  begin
    @(negedge vif.riscv_clk iff (vif.riscv_rst == 1'b1 && (vif.csr_write_en || vif.csr_set_en || vif.csr_clear_en || vif.csr_read_en )))
    csr_reg_txn = riscv_txn::type_id::create("csr_reg_txn");    
    begin 
      csr_reg_txn.csr_write_data                  = vif.csr_write_data                 ;
      csr_reg_txn.csr_write_en                    = vif.csr_write_en                   ;
      csr_reg_txn.csr_set_en                      = vif.csr_set_en                     ;
      csr_reg_txn.csr_clear_en                    = vif.csr_clear_en                   ;
      csr_reg_txn.csr_addr                        = vif.csr_addr                       ;
      csr_reg_txn.csr_read_data                   = vif.csr_read_data                  ;
      probe_csr_port.write(csr_reg_txn);
    end
  end
endtask : sample_csr_reg_data

