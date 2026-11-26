/***********************************************************

File name   : riscv_scoreboard.svh
Description : comparion between DUT output with ref_model output  

***********************************************************/


class riscv_scoreboard extends uvm_scoreboard;

  `uvm_component_utils(riscv_scoreboard)

  uvm_analysis_export#(riscv_txn) alu_out_export;
  uvm_analysis_export#(riscv_txn) probe_pc_export;
  uvm_analysis_export#(riscv_txn) probe_instr_export;
  uvm_analysis_export#(riscv_txn) probe_reg_export;
  uvm_analysis_export#(riscv_txn) probe_mem_export;
  uvm_analysis_export#(riscv_txn) probe_csr_export;
  uvm_analysis_export#(riscv_txn) probe_interrupt_export;
  uvm_analysis_export#(riscv_txn) probe_zic_export;

  uvm_tlm_analysis_fifo#(riscv_txn) alu_out_fifo;
  uvm_tlm_analysis_fifo#(riscv_txn) probe_pc_fifo;
  uvm_tlm_analysis_fifo#(riscv_txn) probe_instr_fifo;
  uvm_tlm_analysis_fifo#(riscv_txn) probe_reg_fifo;
  uvm_tlm_analysis_fifo#(riscv_txn) probe_mem_fifo;
  uvm_tlm_analysis_fifo#(riscv_txn) probe_csr_fifo;
  uvm_tlm_analysis_fifo#(riscv_txn) probe_interrupt_fifo;
  uvm_tlm_analysis_fifo#(riscv_txn) probe_zic_fifo;

  riscv_ref_alu ref_model;
  riscv_config  r_config; 
  riscv_txn  alu_out_q[$], probe_pc_q[$], probe_instr_q[$],  probe_reg_data_q[$], probe_mem_data_q[$], reject_instr_q[$], probe_csr_data_q[$], probe_csr_int_q[$], probe_zic_q[$];
  riscv_txn  probe_pc_txn, probe_instr_txn, probe_reg_txn, probe_mem_txn , probe_csr_txn, probe_interrupt_txn, probe_zic_txn;
  riscv_txn  temp_probe_pc, temp_probe_instruction, temp_in_instruction, temp_driven_instruction, temp_reg_data,temp_probe_csr, temp_alu_out_data, temp_mem_data,reject_alu_out_data , temp_probe_interrupt , temp_probe_zic;
  riscv_txn  pc_temp, instr_temp, reg_temp, mem_temp, in_temp, alu_temp, peek_temp , csr_temp, interrupt_temp, zic_temp;
  riscv_txn  in_txn, out_txn, alu_txn;

  static logic [31:0]  instruction_req_count = '0,instruction_operated = '0;
  static logic         initial_count = '0;
  static logic [2:0]   int_q_size = 0 ;
  static int           ret_q_size = 0 ; 
  static logic         interrupt_flg=0;
  static logic         return_flg = 0;
  static int           int_cnt_scb = 0;
  static int sync_flg=1;

  logic         stall_pipe = '0, stall_temp = '0;
  int count,error,temp_count;
  int unsigned  fin, fin1;	 
  extern function new(string name="riscv_scoreboard", uvm_component parent=null);
  extern function void build_phase(uvm_phase phase);
  extern function void connect_phase(uvm_phase phase);
  extern task reset_phase(uvm_phase phase);
  extern task main_phase(uvm_phase phase);

  extern task get_probe_instructions();  
  extern task compare_data();
  extern function void perform_operation(riscv_txn  temp_in_instruction);
  extern task normal_operation(riscv_txn  temp_in_instruction);
  extern task compare_pc_value(riscv_txn temp_probe_pc);
  extern task compare_OUT_instruction(riscv_txn  temp_in_instruction);
  extern task compare_alu_out();
  extern task compare_reg_data(riscv_txn temp_in_instruction);
  extern task compare_mem_data();
  extern task compare_csr_data(riscv_txn temp_in_instruction);
  extern function void report_phase(uvm_phase phase);

endclass : riscv_scoreboard

function riscv_scoreboard::new(string name="riscv_scoreboard",uvm_component parent=null);
  super.new(name,parent);
  alu_out_export = new("alu_out_export",this);
  probe_pc_export = new("probe_pc_export",this);
  probe_instr_export = new("probe_instr_export",this);
  probe_reg_export = new("probe_reg_export",this);
  probe_mem_export = new("probe_mem_export",this);
  probe_csr_export = new("probe_csr_export",this);
  probe_interrupt_export = new("probe_interrupt_export",this);
  probe_zic_export = new("probe_zic_export",this);

  alu_out_fifo = new("alu_out_fifo",this);
  probe_pc_fifo = new("probe_pc_fifo",this);			
  probe_instr_fifo = new("probe_intr_fifo",this);			
  probe_reg_fifo = new("probe_reg_fifo",this);			
  probe_mem_fifo = new("probe_mem_fifo",this);			
  probe_csr_fifo = new("probe_csr_fifo",this);			
  probe_interrupt_fifo = new("probe_interrupt_fifo",this);			
  probe_zic_fifo = new("probe_zic_fifo",this);			
endfunction : new

function void riscv_scoreboard::build_phase(uvm_phase phase);
  super.build_phase(phase);
  begin
    if(!uvm_config_db #(riscv_config)::get(null,"uvm_test_top.env","CONFIGURATION",r_config))
      `uvm_fatal("FATAL","cannot get() GLOBAL from uvm_config_db in SCB. Have you set() it?")
  end
  ref_model = riscv_ref_alu::type_id::create("ref_model");
  in_txn = riscv_txn::type_id::create("in_txn");
  out_txn = riscv_txn::type_id::create("mon_txn");
  temp_in_instruction =  riscv_txn::type_id::create("temp_in_instruction");
  temp_probe_pc = riscv_txn::type_id::create("temp_probe_pc");
  temp_probe_instruction = riscv_txn::type_id::create("temp_probe_instruction");
  temp_reg_data =  riscv_txn::type_id::create("temp_reg_data");
  temp_mem_data =  riscv_txn::type_id::create("temp_mem_data");
  temp_alu_out_data =  riscv_txn::type_id::create("temp_alu_out_data");
  temp_probe_csr =  riscv_txn::type_id::create("temp_probe_csr");
  temp_probe_interrupt = riscv_txn::type_id :: create("temp_probe_interrupt");
  temp_probe_zic = riscv_txn::type_id :: create("temp_probe_zic");
endfunction : build_phase
	
function void riscv_scoreboard::connect_phase(uvm_phase phase);
  super.connect_phase(phase);  
  begin
    alu_out_export.connect(alu_out_fifo.analysis_export);
    probe_pc_export.connect(probe_pc_fifo.analysis_export);
    probe_instr_export.connect(probe_instr_fifo.analysis_export);
    probe_reg_export.connect(probe_reg_fifo.analysis_export);
    probe_mem_export.connect(probe_mem_fifo.analysis_export);
    probe_csr_export.connect(probe_csr_fifo.analysis_export);
    probe_interrupt_export.connect(probe_interrupt_fifo.analysis_export);
    probe_zic_export.connect(probe_zic_fifo.analysis_export);
  end
endfunction : connect_phase

task riscv_scoreboard::reset_phase(uvm_phase phase);
  phase.raise_objection(this);
    r_config.instructions_executed_count = 0;
    ref_model.program_counter = 20'h08100;
    alu_out_q.delete();
    probe_pc_q.delete();
    probe_instr_q.delete();
    probe_reg_data_q.delete();
    probe_mem_data_q.delete();
    reject_instr_q.delete();
    probe_csr_data_q.delete();
    probe_csr_int_q.delete();
    probe_zic_q.delete();
    ref_model.reset_zic_priority_values();
 phase.drop_objection(this);

endtask : reset_phase
task riscv_scoreboard::main_phase(uvm_phase phase);
  super.main_phase(phase);
  fork
 //   ref_model.reg_0();                   //--- grounding register_0 in ref_model
 //   ref_model.csr_reg();               //--- grounding csr_reg in ref_model
 //   get_probe_instructions();            //--- acquire probed signals data
 //   compare_data();                      //--- comparing data from rtl to ref_model
  join
endtask : main_phase

	
task riscv_scoreboard::get_probe_instructions();
  fork
    forever
    begin
      alu_out_fifo.get(alu_txn);
      alu_temp = new alu_txn;
     if(alu_temp.stall_pipeline)
     begin
        stall_temp = 1;
     end
     if(stall_temp) 
     begin
        temp_count++;
        if(temp_count==3)
        begin
          stall_temp = 0;
          temp_count = 0;
        end
     end
     else begin
      alu_out_q.push_back(alu_temp);        //--- storing alu_output data into queue
      end
    end

    forever
    begin
      probe_pc_fifo.get(probe_pc_txn);
      pc_temp = new probe_pc_txn;
      probe_pc_q.push_back(pc_temp);                   //--- storing probed pc data into queue 
    end	  
    forever
    begin
      probe_instr_fifo.get(probe_instr_txn);
      instr_temp = new probe_instr_txn;
      if(!$isunknown(instr_temp.OUT_instruction))
      probe_instr_q.push_back(instr_temp);             //--- storing probed signals data into queue 
    end
    forever
    begin
      probe_reg_fifo.get(probe_reg_txn);
      reg_temp = new probe_reg_txn;
      probe_reg_data_q.push_back(probe_reg_txn);       //--- storing probed registers data into queue
    end
    forever
    begin
      probe_mem_fifo.get(probe_mem_txn);
      mem_temp = new probe_mem_txn;
      probe_mem_data_q.push_back(probe_mem_txn);       //--- storing probed memory data into queue
    end

    forever
    begin
      probe_csr_fifo.get(probe_csr_txn);
      csr_temp = new probe_csr_txn;
      probe_csr_data_q.push_back(probe_csr_txn);       //--- storing probed csr data into queue
    end

    forever
    begin
      probe_interrupt_fifo.get(probe_interrupt_txn);
      interrupt_temp = new probe_interrupt_txn;
      probe_csr_int_q.push_back(probe_interrupt_txn); // Storing probe csr data into queue
    end

   forever
    begin
      probe_zic_fifo.get(probe_zic_txn);
      zic_temp = new probe_zic_txn;
      probe_zic_q.push_back(probe_zic_txn); // Storing probe csr data into queue
    end
  join_none
endtask : get_probe_instructions

task riscv_scoreboard::compare_data();
  forever
  begin
    wait(probe_pc_q.size>0 && probe_instr_q.size>0 && alu_out_q.size>0);
    begin
      //////////////////  Branch is  enabled //////////////////

      if(ref_model.branch_enable)        
      begin
       temp_probe_instruction = probe_instr_q.pop_front; 
       
       ////////////// Stall ////////////////
       if(temp_probe_instruction.stall_pipeline) 
        begin
          reject_instr_q.push_back(temp_probe_instruction);
        end

       ////////////// No Stall ////////////////
       else      
        begin
          probe_instr_q.push_front(temp_probe_instruction); 
          //Read instruction - from PC value
      	  temp_in_instruction.IN_instruction = {r_config.instr_memory[ref_model.program_counter+3],
		                                        r_config.instr_memory[ref_model.program_counter+2],
                                   				r_config.instr_memory[ref_model.program_counter+1],
                           						r_config.instr_memory[ref_model.program_counter]};

   
    	  `uvm_info("SCB: BEGIN    ",$sformatf("0x%0h_instr_chk : begin",ref_model.program_counter),UVM_MEDIUM)
          temp_in_instruction.instruction_unpack(temp_in_instruction.IN_instruction);
          `uvm_info("SCB: IN_INSTR ",temp_in_instruction.get_transaction_print(),UVM_MEDIUM)

          // branch disable depends on branch enable - updated one cycle later     

          ref_model.program_counter = ref_model.branch_disable?ref_model.temp_pc:ref_model.program_counter+4;

                      
           // TRAP EXIT
          if(ref_model.temp_return == 1) // the instruction of return
            ret_q_size = ret_q_size + 1;

          // Probe ZIC signals : in case of external interrupt assertion 
          //Caution : should be above interrupt probe. 
         if(probe_zic_q.size>0)       
            begin
              temp_probe_zic = probe_zic_q.pop_front;
              ref_model.zic_operation(temp_probe_zic, temp_in_instruction);
            end  

          //Probes CSR & interrupt specific signals
          if(probe_csr_int_q.size>0)     
             begin
              temp_probe_interrupt = probe_csr_int_q.pop_front;
              ref_model.trap_entry(temp_probe_interrupt, temp_in_instruction);
              ref_model.trap_exit(temp_probe_interrupt, temp_in_instruction);
             end

              
          //Comparison logic - in case of Branch enabled : only PC_CHK along with INSTR_CHK
           
          temp_probe_pc = probe_pc_q.pop_front;
          compare_pc_value(temp_probe_pc);                       //--- comparison of pc_value
          

          //In case of Branch enable , ALU OUT is discarded
          ref_model.alu_out = 0;
          //temp_alu_out_data = alu_out_q.pop_front();            //---- discarding alu_out

          if(ref_model.branch_disable) 
          // initially it is zero , but as we are in branch_enable =1 loop , branch_disable gets value from branch_enable , and hence the respective PC handling
          begin
            ref_model.branch_enable = 0;
          end
          ref_model.branch_disable = 1;
	      `uvm_info("SCB: END      ",$sformatf("instr_chk : end \n\n"),UVM_MEDIUM)
        end
      end

      //////////////////  Branch is  disabled //////////////////

      else  //branch_enable ==0
      begin
        ref_model.branch_disable = 0;
        temp_probe_instruction = probe_instr_q.pop_front;
         ////////////// Stall ////////////////

        if(temp_probe_instruction.stall_pipeline) 
        begin
          reject_instr_q.push_back(temp_probe_instruction);
        end
        
        //////////////  No Stall ////////////////
        else     
         begin
          probe_instr_q.push_front(temp_probe_instruction);
          temp_in_instruction.IN_instruction = {r_config.instr_memory[ref_model.program_counter+3],
		                                         r_config.instr_memory[ref_model.program_counter+2],
                        						 r_config.instr_memory[ref_model.program_counter+1],
  						                        r_config.instr_memory[ref_model.program_counter]};
        
	     
         `uvm_info("SCB: BEGIN    ",$sformatf("0x%0h_instr_chk : begin",ref_model.program_counter),UVM_MEDIUM)
          temp_in_instruction.instruction_unpack(temp_in_instruction.IN_instruction);

          `uvm_info("SCB: IN_INSTR ",temp_in_instruction.get_transaction_print(),UVM_MEDIUM)
         
          
 
       //Perform Operation , CSR_CHK , INSTR_CHK , REG_CHK , MEM_CHK : in case of  no interrupt 
               
       //TRAP_ENTRY
       if(ref_model.interrupt_active == 1 )
       begin
        if(int_q_size<=3)
          begin
            int_q_size = int_q_size + 1;
            if(ref_model.branch_enable ==1 )
            begin
              ref_model.branch_enable = 0; 
              ref_model.branch_disable = 0;                
            end
           // temp_alu_out_data = alu_out_q.pop_front();    //  discarding alu comparison for load and store operations

            if(int_q_size == 3) 
            begin
             ref_model.interrupt_active =0;
             ref_model.temp_interrupt =0;
             int_q_size = 0;
            end
            ref_model.program_counter =  int_q_size ? ref_model.program_counter + 4 : ref_model.ivt_pc ; 
          end
         else
           normal_operation(temp_in_instruction);
       end        
       
       //TRAP_EXIT
       else if(ref_model.temp_return==1)
         begin    
           if(ret_q_size >=1 && ret_q_size<=3) //rejected instructions : 3 instructions.
            begin
             if(ref_model.branch_enable ==1 )
              begin
                ref_model.branch_enable = 0; 
                ref_model.branch_disable = 0; 
              end
           // temp_alu_out_data = alu_out_q.pop_front();    //  discarding alu comparison for load and store operations
            if(ret_q_size ==3)
              begin
                ref_model.temp_return =0;
                ret_q_size =0;
               end
           
            ref_model.program_counter = ref_model.temp_return ? ref_model.program_counter + 4 : ref_model.return_pc ;
          end 		  
        else
          normal_operation(temp_in_instruction);
        end

        //WITHOUT TRAP_ENTRY & TRAP_EXIT - normal_operation
        else
        begin
          normal_operation(temp_in_instruction);
        end

            

         //TRAP_EXIT 
         if(ref_model.temp_return == 1)   
          ret_q_size = ret_q_size + 1;
           

        //Probe ZIC signals : in case of external interrupt assertion 
        //Caution : should be above interrupt probe. 
        if(probe_zic_q.size>0)    
        begin
           temp_probe_zic = probe_zic_q.pop_front;
           ref_model.zic_operation(temp_probe_zic, temp_in_instruction);
        end

       //Probes CSR & interrupt specific signals
       if(probe_csr_int_q.size>0) 
       begin
         temp_probe_interrupt = probe_csr_int_q.pop_front;
         ref_model.trap_entry(temp_probe_interrupt, temp_in_instruction);
         ref_model.trap_exit(temp_probe_interrupt, temp_in_instruction);
       end

      //  Comparison of pc_value 
      temp_probe_pc = probe_pc_q.pop_front;
      compare_pc_value(temp_probe_pc);                       
        
	  `uvm_info("SCB: END      ",$sformatf("instr_chk : end \n\n"),UVM_MEDIUM)

	   //  creating log file for operated instruction
	       fin=$fopen("operated_instruction.log","a");
           $fdisplay(fin, "At %00h REF : pc : %0h instr : %h operaton : %s rs1 : %d rs2 : %d rd : %d imm : %0d reg_addr : %d reg_data : 0x%h mem_addr : %0d mem_data : 0x%h",ref_model.program_counter-4,ref_model.program_counter,temp_in_instruction.IN_instruction,temp_in_instruction.operation.name,temp_in_instruction.rs1,temp_in_instruction.rs2,temp_in_instruction.rd,$signed(temp_in_instruction.immediate),temp_in_instruction.rd,ref_model.reg_memory[temp_in_instruction.rd],ref_model.write_address,ref_model.reg_memory[temp_in_instruction.rs2]);	
           $fdisplay(fin, "At %0h DUT : pc : %0h instr : %h operaton : %s rs1 : %d rs2 : %d rd : %d imm : %0d reg_addr : %d reg_data : 0x%h mem_addr : %0d mem_data : 0x%h\n",temp_probe_pc.program_counter-4,temp_probe_pc.program_counter,temp_probe_instruction.IN_instruction,temp_probe_instruction.operation.name,temp_probe_instruction.rs1,temp_probe_instruction.rs2,temp_probe_instruction.rd,$signed(temp_probe_instruction.immediate),temp_reg_data.reg_wr_addr,temp_reg_data.reg_wr_data,temp_mem_data.mem_wr_addr,temp_mem_data.mem_wr_data);	
           $fclose(fin);
	   
        end
      end
    end
      if(ref_model.program_counter == (`INST_MEM_START_ADDR_H + (r_config.no_of_instructions*4)-4))
      r_config.instructions_executed_count = r_config.no_of_instructions;
  end

endtask : compare_data  

task riscv_scoreboard::compare_pc_value(riscv_txn temp_probe_pc);
  begin
    //--- Program counter check
    //interrupt_vector_table_pc_jump
    if(ref_model.temp_interrupt)
    begin
        if(temp_probe_pc.program_counter != ref_model.program_counter)
    begin 
      `uvm_error("SCB:PC_CHK ",$sformatf("error : interrupt scenario : rtl_pc = 0x%0h  ref_pc = 0x%0h ",temp_probe_pc.program_counter,ref_model.program_counter))
      error++;
    end
    else
      begin
      `uvm_info("SCB: PC_CHK ",$sformatf("success: interrupt_scenario : rtl_pc = 0x%0h ref_pc = 0x%0h ",temp_probe_pc.program_counter,ref_model.program_counter),UVM_MEDIUM)
      end

    end 
    else
    begin
    if(temp_probe_pc.program_counter != ref_model.program_counter)
    begin 
      `uvm_error("SCB:PC_CHK   ",$sformatf("error : rtl_pc = 0x%0h  ref_pc = 0x%0h ",temp_probe_pc.program_counter,ref_model.program_counter))
      error++;
    end
    else
      `uvm_info("SCB: PC_CHK   ",$sformatf("success: rtl_pc = 0x%0h ref_pc = 0x%0h ",temp_probe_pc.program_counter,ref_model.program_counter),UVM_MEDIUM)

    end
  end

endtask : compare_pc_value

task riscv_scoreboard::compare_OUT_instruction(riscv_txn  temp_in_instruction);
  begin
    wait(probe_instr_q.size>0)
    temp_probe_instruction = probe_instr_q.pop_front;
    r_config.out_instr_count++;
    // --- OUT_instruction from instruction memory comparison
    if(temp_in_instruction.IN_instruction != temp_probe_instruction.OUT_instruction)
    begin
      `uvm_error("SCB:INSTR_CHK",$sformatf("error: rtl_out_instr = 0x%0h ref_out_intr = 0x%0h ",temp_probe_instruction.OUT_instruction,temp_in_instruction.IN_instruction))
      error++;
    end
    else
      `uvm_info("SCB: INSTR_CHK",$sformatf("success: rtl_out_instr = 0x%0h ref_out_instr = 0x%0h ",temp_probe_instruction.OUT_instruction,temp_in_instruction.IN_instruction),UVM_MEDIUM)

  temp_probe_instruction.instruction_unpack(temp_probe_instruction.OUT_instruction);
  end      


endtask : compare_OUT_instruction

task riscv_scoreboard::compare_alu_out();
  begin
    wait(alu_out_q.size>0);

    temp_alu_out_data = alu_out_q.pop_front;
    // $display("temp_alu_out_data 9999 : 0x%0h ", temp_alu_out_data.alu_out);


    if(temp_alu_out_data.alu_out != ref_model.alu_out)
    begin
      `uvm_error("SCB: ALU_CHK ",$sformatf("error: rtl_alu_out = 0x%0h ref_alu_out = 0x%0h ",temp_alu_out_data.alu_out,ref_model.alu_out))
      error++;
    end
  //  else if(temp_alu_out_data.zero != (ref_model.zero_flag))
  //  begin
  //    `uvm_error("SCB: ALU_CHK ",$sformatf("error: zero_flag_incorrect rtl_zero_flag = %0d ref_zero_flag = %0d rtl_alu_out = 0x%0h ref_alu_out = 0x%0h ",temp_alu_out_data.zero,ref_model.zero_flag,temp_alu_out_data.alu_out,ref_model.alu_out))
  //    error++;
  //  end
  //  else if(temp_alu_out_data.carry != ref_model.carry)
  //  begin
  //    `uvm_error("SCB: ALU CHK ",$sformatf("error: carry_incorrect rtl_carry = %0d ref_carry = %0d rtl_alu_out = 0x%0h ref_alu_out = 0x%0h ",temp_alu_out_data.carry,ref_model.carry,temp_alu_out_data.alu_out,ref_model.alu_out))
  //    error++;
  //  end
    else
      `uvm_info("SCB: ALU_CHK  ",$sformatf("success: rtl_alu_out = 0x%0h ref_alu_out = 0x%0h ",temp_alu_out_data.alu_out,ref_model.alu_out),UVM_MEDIUM)
    
  end 
endtask : compare_alu_out

task riscv_scoreboard::compare_reg_data(riscv_txn temp_in_instruction);
  begin
    wait(probe_reg_data_q.size>0); 
    temp_reg_data = probe_reg_data_q.pop_front;    
    if(((temp_reg_data.reg_wr_addr != temp_in_instruction.rd) || (temp_reg_data.reg_wr_data != ref_model.reg_memory[temp_in_instruction.rd]))&& (temp_in_instruction.rd !=0))
    begin
     if(temp_in_instruction.instruction == CSR_TYPE && !(temp_in_instruction.instruction == INVALID_TYPE))
         `uvm_error("SCB: REG_CHK - CSR ",$sformatf("error: rtl_rd = %0d rtl_prev_csr_read_data = 0x%0h ref_rd = %0d ref_prev_csr_read_data = 0x%0h ",temp_reg_data.reg_wr_addr,temp_reg_data.reg_wr_data,temp_in_instruction.rd,ref_model.reg_memory[temp_in_instruction.rd]))
     else 
      `uvm_error("SCB: REG_CHK ",$sformatf("error: rtl_rd = %0d rtl_wr_data = 0x%0h ref_rd = %0d ref_wr_data = 0x%0h ",temp_reg_data.reg_wr_addr,temp_reg_data.reg_wr_data,temp_in_instruction.rd,ref_model.reg_memory[temp_in_instruction.rd]))
      error++;
    end
    else
     if(temp_in_instruction.instruction == CSR_TYPE && !(temp_in_instruction.instruction == INVALID_TYPE))
       `uvm_info("SCB: REG_CHK - CSR ",$sformatf("success: rtl_rd = %0d rtl_prev_csr_read_data = 0x%0h ref_rd = %0d ref_prev_csr_read_data = 0x%0h ",temp_reg_data.reg_wr_addr,temp_reg_data.reg_wr_data,temp_in_instruction.rd,ref_model.reg_memory[temp_in_instruction.rd]),UVM_MEDIUM)
     else
       `uvm_info("SCB: REG_CHK  ",$sformatf("success: rtl_rd = %0d rtl_wr_data = 0x%0h ref_rd = %0d ref_wr_data = 0x%0h ",temp_reg_data.reg_wr_addr,temp_reg_data.reg_wr_data,temp_in_instruction.rd,ref_model.reg_memory[temp_in_instruction.rd]),UVM_MEDIUM)
  end
endtask : compare_reg_data

task riscv_scoreboard::compare_mem_data();
  begin
    wait(probe_mem_data_q.size>0);
    temp_mem_data = probe_mem_data_q.pop_front; 
    if((temp_mem_data.mem_wr_addr != ref_model.write_address) || (temp_mem_data.mem_wr_data != ref_model.reg_memory[temp_in_instruction.rs2]) || temp_mem_data.mem_byte_en != ref_model.strobe)
    begin
      `uvm_error("SCB: MEM_CHK  ",$sformatf("error: rtl_strb = 0x%h rtl_wr_addr = 0x%0h rtl_wr_data = 0x%0h ref_strb = 0x%h ref_wr_addr = 0x%0h ref_wr_data = 0x%0h",temp_mem_data.mem_byte_en,temp_mem_data.mem_wr_addr,temp_mem_data.mem_wr_data,ref_model.strobe,ref_model.write_address, ref_model.reg_memory[temp_in_instruction.rs2])) 
      error++;
    end
    else
      `uvm_info("SCB: MEM_CHK  ",$sformatf("success: rtl_strb = 0x%h rtl_wr_addr = 0x%0h rtl_wr_data = 0x%0h ref_strb = 0x%h ref_wr_addr = 0x%0h ref_wr_data = 0x%0h",temp_mem_data.mem_byte_en,temp_mem_data.mem_wr_addr,temp_mem_data.mem_wr_data,ref_model.strobe,ref_model.write_address, ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
  end
endtask : compare_mem_data

//CSR registers check
task riscv_scoreboard::compare_csr_data(riscv_txn temp_in_instruction);
  begin
    wait(probe_csr_data_q.size>0);
    temp_probe_csr = probe_csr_data_q.pop_front;
    
    if(temp_in_instruction.operation==CSRRW || temp_in_instruction.operation== CSRRWI)
    begin
    ref_model.csrrw_operation(temp_probe_csr, temp_in_instruction);
    end 
    if(temp_in_instruction.operation==CSRRS  || temp_in_instruction.operation== CSRRSI)
    begin
     ref_model.csrrs_operation(temp_probe_csr, temp_in_instruction);
    end  

    if(temp_in_instruction.operation==CSRRC  || temp_in_instruction.operation== CSRRCI)
    begin
       ref_model.csrrc_operation(temp_probe_csr, temp_in_instruction);
    end  
   
   ////////////// Comparison CSR ////////////
   //ref_model.reg_memory[temp_in_instruction.rs1] : needs to be masked 
    if(temp_probe_csr.final_csr_read_data != temp_probe_csr.temp_csr_rs1_masked_data) //rs1 or immediate 
    begin
      // Data read from CSR is proper
        // RS1 : value to be written ,  CSR_ADDR to be updated , and CSR data already present in location
        if(temp_in_instruction.operation==CSRRCI || temp_in_instruction.operation==CSRRSI ||temp_in_instruction.operation==CSRRWI)
            begin 
                `uvm_error("SCB: CSR_CHK ",$sformatf("ref_immediate_data = 0x%0h, Masked immediate data : = 0x%0h,  CSR Address = 0x%0h, ref_csr_prev_read_data = 0x%0h , ref_final_csr_data = 0x%0h ",temp_probe_csr.temp_csr_rs1_data, temp_probe_csr.temp_csr_rs1_masked_data , temp_in_instruction.csr_addr,  temp_probe_csr.temp_csr_read_data , temp_probe_csr.final_csr_read_data))
                end
       if(temp_in_instruction.operation==CSRRC || temp_in_instruction.operation==CSRRS ||temp_in_instruction.operation==CSRRW)
            begin 
                 `uvm_error("SCB: CSR_CHK ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  , Masked rs1 : = 0x%0h,  CSR Address = 0x%0h, ref_csr_prev_read_data = 0x%0h , ref_final_csr_data = 0x%0h ",temp_in_instruction.rs1,temp_probe_csr.temp_csr_rs1_data, temp_probe_csr.temp_csr_rs1_masked_data , temp_in_instruction.csr_addr,  temp_probe_csr.temp_csr_read_data , temp_probe_csr.final_csr_read_data))
            end
      error++;
    end 
    else
         if(temp_in_instruction.operation==CSRRCI || temp_in_instruction.operation==CSRRSI ||temp_in_instruction.operation==CSRRWI)
            begin
            `uvm_info("SCB: CSR_CHK ",$sformatf(" ref_immediate_data = 0x%0h, Masked immediate data : = 0x%0h,  CSR Address = 0x%0h, ref_csr_prev_read_data = 0x%0h , ref_final_csr_data = 0x%0h ",temp_probe_csr.temp_csr_rs1_data, temp_probe_csr.temp_csr_rs1_masked_data ,temp_in_instruction.csr_addr,  temp_probe_csr.temp_csr_read_data , temp_probe_csr.final_csr_read_data),UVM_MEDIUM)
            end
     if(temp_in_instruction.operation==CSRRC || temp_in_instruction.operation==CSRRS ||temp_in_instruction.operation==CSRRW)
            begin  
            `uvm_info("SCB: CSR_CHK ",$sformatf("rs1: ref_register_%0d_data = 0x%0h, Masked rs1 : = 0x%0h,  CSR Address = 0x%0h, ref_csr_prev_read_data = 0x%0h , ref_final_csr_data = 0x%0h ",temp_in_instruction.rs1,temp_probe_csr.temp_csr_rs1_data, temp_probe_csr.temp_csr_rs1_masked_data ,temp_in_instruction.csr_addr,  temp_probe_csr.temp_csr_read_data , temp_probe_csr.final_csr_read_data),UVM_MEDIUM)
            end

  end
endtask : compare_csr_data


function void riscv_scoreboard::report_phase(uvm_phase phase);
  `uvm_info("INSTRUCTION COUNT",$sformatf("IN_instruction_count=%0d",instruction_req_count),UVM_MEDIUM)
  if(error>0)
    `uvm_fatal("TEST STATUS",$sformatf("------TEST FAILED-----"))
  else
    `uvm_info("TEST STATUS",$sformatf("------TEST PASSED-----"),UVM_NONE)
  
endfunction : report_phase


function void riscv_scoreboard::perform_operation(riscv_txn  temp_in_instruction);

//--------------R_TYPE_INSTRUCTIONS----------------//	

  if(temp_in_instruction.operation==ADD)
  begin
    `uvm_info("SCB: OPR_ADD  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.add_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==SUB)
  begin
    `uvm_info("SCB: OPR_SUB  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.sub_operation(temp_in_instruction);		
  end    
  
  if(temp_in_instruction.operation==SLL)
  begin
    `uvm_info("SCB: OPR_SLL  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.sll_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==SRL)
  begin
    `uvm_info("SCB: OPR_SRL  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.srl_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==SRA)
  begin
    `uvm_info("SCB: OPR_SRA  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.sra_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==AND)
  begin
    `uvm_info("SCB: OPR_AND  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.and_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==OR)
  begin
    `uvm_info("SCB: OPR_OR   ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.or_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==XOR)
  begin
    `uvm_info("SCB: OPR_XOR  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.xor_operation(temp_in_instruction);
  end    
   
  if(temp_in_instruction.operation==SLT)
  begin
    `uvm_info("SCB: OPR_SLT  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.slt_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==SLTU)
  begin
    `uvm_info("SCB: OPR_SLTU ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.sltu_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==ADDW)
  begin
    `uvm_info("SCB: OPR_ADDW ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.addw_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==SUBW)
  begin
    `uvm_info("SCB: OPR_SUBW ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.subw_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==SLLW)
  begin
    `uvm_info("SCB: OPR_SLLW ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.sllw_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==SRLW)
  begin
    `uvm_info("SCB: OPR_SRLW ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.srlw_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==SRAW)
  begin
    `uvm_info("SCB: OPR_SRAW ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.sraw_operation(temp_in_instruction);
  end    
	
  if(temp_in_instruction.operation==MUL)
  begin
    `uvm_info("SCB: OPR_MUL  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.mul_operation(temp_in_instruction);
  end    

  if(temp_in_instruction.operation==MULH)
  begin
    `uvm_info("SCB: OPR_MULH ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.mulh_operation(temp_in_instruction);
  end    

  if(temp_in_instruction.operation==MULHU)
  begin
    `uvm_info("SCB: OPR_MULHU",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.mulhu_operation(temp_in_instruction);	
  end    
  
  if(temp_in_instruction.operation==MULHSU)
  begin
    `uvm_info("SCB:OPR_MULHSU",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.mulhsu_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==DIV)
  begin
    `uvm_info("SCB: OPR_DIV  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.div_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==DIVU)
  begin
    `uvm_info("SCB: OPR_DIVU ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.divu_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==REM)
  begin
    `uvm_info("SCB: OPR_REM  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.rem_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==REMU)
  begin
    `uvm_info("SCB: OPR_REMU ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.remu_operation(temp_in_instruction);
  end    

//--------------I_TYPE_INSTRUCTIONS---------------//
  if(temp_in_instruction.operation==ADDI)
  begin
   
    `uvm_info("SCB: OPR_ADDI ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM) 
     ref_model.addi_operation(temp_in_instruction);
    
  end 

    if(temp_in_instruction.operation==MRET)
  begin
    `uvm_info("SCB: OPR_MRET ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)    
    ref_model.mret_operation(temp_in_instruction);
  end  
  
  if(temp_in_instruction.operation==SLLI)		
  begin
    `uvm_info("SCB: OPR_SLLI ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.slli_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==SRLI)
  begin
    `uvm_info("SCB: OPR_SRLI ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.srli_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==SRAI)
  begin
    `uvm_info("SCB: OPR_SRAI ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.srai_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==ANDI)
  begin
    `uvm_info("SCB: OPR_ANDI ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.andi_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==ORI)
  begin
    `uvm_info("SCB: OPR_ORI  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.ori_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==XORI)
  begin
    `uvm_info("SCB: OPR_XORI ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.xori_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==SLTI)
  begin
    `uvm_info("SCB: OPR_SLTI ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.slti_operation(temp_in_instruction);							 
  end    
  
  if(temp_in_instruction.operation==SLTIU)  
  begin
    `uvm_info("SCB: OPR_SLTIU",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.sltiu_operation(temp_in_instruction);
  end    
 
  if(temp_in_instruction.operation==ADDIW)
  begin
    `uvm_info("SCB: OPR_ADDIW",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.addiw_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==SLLIW)
  begin
    `uvm_info("SCB: OPR_SLLIW",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.slliw_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==SRLIW)
  begin
    `uvm_info("SCB: OPR_SRLIW",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.srliw_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==SRAIW)
  begin
    `uvm_info("SCB: OPR_SRAIW",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.sraiw_operation(temp_in_instruction);
  end    

  if(temp_in_instruction.operation==LB)
  begin
    `uvm_info("SCB: OPR_LB   ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.lb_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==LH)
  begin
    `uvm_info("SCB: OPR_LH   ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.lh_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==LW)
  begin
    `uvm_info("SCB: OPR_LW   ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.lw_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==LD)
  begin
    `uvm_info("SCB: OPR_LD   ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.ld_operation(temp_in_instruction);			
  end    
  
  if(temp_in_instruction.operation==LBU)
  begin
    `uvm_info("SCB: OPR_LBU  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.lbu_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==LHU)
  begin
    `uvm_info("SCB: OPR_LHU  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.lhu_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==LWU)
  begin
    `uvm_info("SCB: OPR_LWU  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.lwu_operation(temp_in_instruction);
  end    

  if(temp_in_instruction.operation==JALR)
  begin
    `uvm_info("SCB: OPR_JALR ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.jalr_operation(temp_in_instruction);
  end   

   
  

//--------------S_TYPE_INSTRUCTIONS---------------//
  if(temp_in_instruction.operation==SB)					
  begin
    `uvm_info("SCB: OPR_SB   ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.sb_operation(temp_in_instruction);				
  end    
  
  if(temp_in_instruction.operation==SH)					
  begin
    `uvm_info("SCB: OPR_SH   ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.sh_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==SW)					
  begin
    `uvm_info("SCB: OPR_SW   ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.sw_operation(temp_in_instruction);				
  end    
  
  if(temp_in_instruction.operation==SD)					
  begin
    `uvm_info("SCB: OPR_SD   ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.sd_operation(temp_in_instruction);
  end    

//--------------U_TYPE_INSTRUCTIONS---------------//
  if(temp_in_instruction.operation==AUIPC)	
  begin
    `uvm_info("SCB: OPR_AUIPC",$sformatf("immediate = 0x%0h",temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.auipc_operation(temp_in_instruction);      
  end    
  
  if(temp_in_instruction.operation==LUI)
  begin
    `uvm_info("SCB: OPR_LUI  ",$sformatf("immediate = 0x%0h",temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.lui_operation(temp_in_instruction);
  end    

//--------------SB_TYPE_INSTRUCTIONS---------------//
  if(temp_in_instruction.operation==BEQ)
  begin
    `uvm_info("SCB: OPR_BEQ  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.beq_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==BNE)
  begin
    `uvm_info("SCB: OPR_BNE  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.bne_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==BLT)
  begin
    `uvm_info("SCB: OPR_BLT  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.blt_operation(temp_in_instruction);					
  end    
  
  if(temp_in_instruction.operation==BGE)
  begin
    `uvm_info("SCB: OPR_BGE  ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.bge_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==BLTU)
  begin
    `uvm_info("SCB: OPR_BLTU ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.bltu_operation(temp_in_instruction);
  end    
  
  if(temp_in_instruction.operation==BGEU)
  begin
    `uvm_info("SCB: OPR_BGEU ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.bgeu_operation(temp_in_instruction);
  end    

//--------------UJ_TYPE_INSTRUCTIONS---------------//
 if(temp_in_instruction.operation==JAL)
  begin
    `uvm_info("SCB: OPR_JAL  ",$sformatf("immediate = 0x%0h ",temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.jal_operation(temp_in_instruction);	
  end    

//--------------INVALID INSTRUCTIONS---------------//
 if(temp_in_instruction.operation==INVALID_OPER)
  begin
    `uvm_info("SCB:INVALID_OPER",$sformatf("NO OPERATION PERFORMED"),UVM_MEDIUM)
    ref_model.invalid_operation(temp_in_instruction);	
  end    

// New instr
  if(temp_in_instruction.operation==MULW)
  begin
    `uvm_info("SCB: OPR_MULW ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.mulw_operation(temp_in_instruction);
  end     //

  if(temp_in_instruction.operation==DIVW)
  begin
    `uvm_info("SCB: OPR_DIVW ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.divw_operation(temp_in_instruction);
  end     //

  if(temp_in_instruction.operation==DIVUW)
  begin
    `uvm_info("SCB: OPR_DIVUW ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.divuw_operation(temp_in_instruction);
  end     //  

  if(temp_in_instruction.operation==REMW)
  begin
    `uvm_info("SCB: OPR_REMW ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.remw_operation(temp_in_instruction);
  end     // 

  if(temp_in_instruction.operation==REMUW)
  begin
    `uvm_info("SCB: OPR_REMUW ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.remuw_operation(temp_in_instruction);
  end     // 

  if(temp_in_instruction.operation==ROL)
  begin
    `uvm_info("SCB: OPR_ROL ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.rol_operation(temp_in_instruction);
  end     // 

  if(temp_in_instruction.operation==ROR)
  begin
    `uvm_info("SCB: OPR_ROR ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.ror_operation(temp_in_instruction);
  end     //  

  if(temp_in_instruction.operation==CGT)
  begin
    `uvm_info("SCB: OPR_CGT ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.cgt_operation(temp_in_instruction);
  end     //

  if(temp_in_instruction.operation==CGTE)
  begin
    `uvm_info("SCB: OPR_CGTE ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.cgte_operation(temp_in_instruction);
  end     //  

  if(temp_in_instruction.operation==CGTU)
  begin
    `uvm_info("SCB: OPR_CGTU ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.cgtu_operation(temp_in_instruction);
  end     // 

  if(temp_in_instruction.operation==CGTEU)
  begin
    `uvm_info("SCB: OPR_CGTEU ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.cgteu_operation(temp_in_instruction);
  end     // 

  if(temp_in_instruction.operation==CLT)
  begin
    `uvm_info("SCB: OPR_CLT ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.clt_operation(temp_in_instruction);
  end     // 

  if(temp_in_instruction.operation==CLTE)
  begin
    `uvm_info("SCB: OPR_CLTE ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.clte_operation(temp_in_instruction);
  end     // 

  if(temp_in_instruction.operation==CLTU)
  begin
    `uvm_info("SCB: OPR_CLTU ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.cltu_operation(temp_in_instruction);
  end     // 

  if(temp_in_instruction.operation==CLTEU)
  begin
    `uvm_info("SCB: OPR_CLTEU ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.clteu_operation(temp_in_instruction);
  end     // 

  if(temp_in_instruction.operation==CEQ)
  begin
    `uvm_info("SCB: OPR_CEQ ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.ceq_operation(temp_in_instruction);
  end     // 

  if(temp_in_instruction.operation==CNE)
  begin
    `uvm_info("SCB: OPR_CNE ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  rs2: ref_register_%0d_data = 0x%0h",temp_in_instruction.rs1,ref_model.reg_memory[temp_in_instruction.rs1],temp_in_instruction.rs2,ref_model.reg_memory[temp_in_instruction.rs2]),UVM_MEDIUM)
    ref_model.cne_operation(temp_in_instruction);
  end     // 
	    if(temp_in_instruction.operation==RORI)
  begin
     `uvm_info("SCB: OPR_RORI ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model    .reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.rori_operation(temp_in_instruction);
  end //

   if(temp_in_instruction.operation==ROLI)
   begin
     `uvm_info("SCB: OPR_ROLI ",$sformatf("rs1: ref_register_%0d_data = 0x%0h  immediate = 0x%0h",temp_in_instruction.rs1,ref_model    .reg_memory[temp_in_instruction.rs1],temp_in_instruction.immediate),UVM_MEDIUM)
     ref_model.roli_operation(temp_in_instruction);
   end  //  
	  if(temp_in_instruction.operation==MVIR)
  begin
    `uvm_info("SCB: OPR_MVIR  ",$sformatf("immediate = 0x%0h",temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.mvir_operation(temp_in_instruction);
  end    //

  if(temp_in_instruction.operation==MVIRU)
  begin
    `uvm_info("SCB: OPR_MVIRU  ",$sformatf("immediate = 0x%0h",temp_in_instruction.immediate),UVM_MEDIUM)
    ref_model.mviru_operation(temp_in_instruction);
  end    //

endfunction : perform_operation


task riscv_scoreboard::normal_operation(riscv_txn  temp_in_instruction);
begin
 perform_operation(temp_in_instruction); //performs operation



 //Comparison out instruction
 compare_OUT_instruction(temp_in_instruction); 

 
   //Compare CSR register 
 if(temp_in_instruction.instruction == CSR_TYPE && !(temp_in_instruction.instruction == INVALID_TYPE))
    begin 
      compare_csr_data( temp_in_instruction);                     //   comparison of csr_data in rtl to ref_model memory
    end
 if(temp_in_instruction.instruction == CSRI_TYPE && !(temp_in_instruction.instruction == INVALID_TYPE))
    begin
      compare_csr_data( temp_in_instruction);                     //   comparison of csr_data in rtl to ref_model memory
     end	

 // Comparison of alu_out from rtl to alu_out of ref_model
 if((temp_in_instruction.instruction == SB_TYPE)
                ||(temp_in_instruction.instruction==S_TYPE)
                ||(temp_in_instruction.operation == LB)
                ||(temp_in_instruction.operation == LH)
                ||(temp_in_instruction.operation == LW)
                ||(temp_in_instruction.operation == LD)
                ||(temp_in_instruction.operation == LBU)
                ||(temp_in_instruction.operation == LHU)
                ||(temp_in_instruction.operation == LWU)
                ||(temp_in_instruction.operation == MRET) )
  begin
  //  temp_alu_out_data = alu_out_q.pop_front();    //  discarding alu comparison for load and store operations
  end
  else
    compare_alu_out(); 


  //Comparison of rtl registers data to ref_model registers
  if(!(temp_in_instruction.instruction == SB_TYPE) && !(temp_in_instruction.instruction == S_TYPE) && !(temp_in_instruction.instruction == INVALID_TYPE)
                 && !(temp_in_instruction.operation == MRET))
    compare_reg_data(temp_in_instruction); 

  //Comparison of memory_data in rtl to ref_model memory     
  if(temp_in_instruction.instruction == S_TYPE && !(temp_in_instruction.instruction == INVALID_TYPE))
    compare_mem_data();  



                                 

end       
endtask : normal_operation


