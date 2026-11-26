/***********************************************************
File name   : riscv_instr_gen.svh
Description : generates random instruction
***********************************************************/
class riscv_instr_gen extends uvm_object;
  
  `uvm_object_utils(riscv_instr_gen)
  riscv_txn         instr;
  int unsigned      instr_count;
  int unsigned      fin;
  OPERATION         instr_oper;
  INSTRUCTION_TYPE  instr_type;
  bit               loop_instr;
  bit               branch_instr;
  bit             load_instr;
  bit            stote_instr;
  bit            jump_instr;
  logic [31:0]   instr_array[int];
  logic [4:0] b_rs1 =0;
  logic [4:0] b_rs2 =0;
  logic [31:0]b_imm =0;
  logic [31:0] address;
  logic [4:0] base_reg;
  int unsigned pc =0;
  logic signed [31:0] b_imm1 = 0;
  logic signed [31:0] b_imm2 = 0;
 
  function new(string name="riscv_random_instr_gen");
    super.new(name);
    instr = riscv_txn :: type_id :: create("instr");	
  endfunction : new
  
  function nop_instr();
    for(int i=instr_count; i<instr_count+5; i++)
     begin
        if(instr.randomize() with {instr.instruction == R_TYPE;instr.operation == ADD;instr.rd==0;instr.rs1==0;instr.rs2==0;})
        begin
          instr.instruction_pack(instr.instruction,instr.operation, instr.csr_register, instr.IN_instruction);	  
          instr_array[i] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
      end

  endfunction

//---------------single operation instruction generator------------//
  function void oper_gen();
    for(int i=0; i<instr_count; i++)
    begin
      if(instr.randomize() with {instr.operation == instr_oper;})
      begin
        instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register, instr.IN_instruction);	  
        instr_array[i] = instr.IN_instruction;
      end
      else
        `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
    end
  endfunction : oper_gen
//-----------------------------------------------------------------//

//------------ R_TYPE instruction generator------------------------//
  function void r_type_instr_gen();
      for(int i=0; i<instr_count; i++)
      begin
        if(instr.randomize() with {instr.instruction == R_TYPE;})
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);	  
          instr_array[i] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
      end
  endfunction : r_type_instr_gen
//-----------------------------------------------------------------//

//------------ I_TYPE instruction generator------------------------//
  function void i_type_instr_gen();
      for(int i=0; i<instr_count; i++)
      begin
        if(instr.randomize() with {instr.instruction == I_TYPE; 
				   !(operation inside { LB, LH, LW, LD, LBU, LHU, LWU, JALR});})
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);	  
          instr_array[i] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
      end
  endfunction : i_type_instr_gen
//-----------------------------------------------------------------//


//------------ CSR_TYPE instruction generator------------------------//
  function void  csr_type_instr_gen();
      for(int i=0; i<instr_count; i++)
      begin
        if(instr.randomize() with {instr.instruction == CSR_TYPE;})
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);	  
          instr_array[i] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
      end
  endfunction : csr_type_instr_gen
  //-----------------------------------------------------------------//

//------------ CSRI_TYPE instruction generator------------------------//
  function void  csri_type_instr_gen();
      for(int i=0; i<instr_count; i++)
      begin
        if(instr.randomize() with {instr.instruction == CSRI_TYPE;})
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);	  
          instr_array[i] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
      end
  endfunction : csri_type_instr_gen
  //-----------------------------------------------------------------//


 
//------------ store instruction generator------------------------//
  function void store_instr_gen();
      for(int i=0; i<instr_count; i=i+2)
      begin
        if(instr.randomize() with {instr.operation == LUI; instr.rd !=0; instr.immediate>=`DATA_MEM_START_ADDR_H; instr.immediate<=`DATA_MEM_END_ADDR_H;})
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
          address = instr.immediate;	
          base_reg = instr.rd;  
          instr_array[i] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))

        if(instr.randomize() with {instr.instruction == S_TYPE; 
	                           if(address == `DATA_MEM_START_ADDR_H) instr.immediate[11] == 0; 
	                           if(address == `DATA_MEM_END_ADDR_H) instr.immediate[11] == 1; 
				   instr.rs1 == base_reg; })
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
          instr_array[i+1] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
      end
  endfunction : store_instr_gen
//-----------------------------------------------------------------//


//------------ load instruction generator------------------------//
  function void load_instr_gen();
      for(int i=0; i<instr_count; i=i+2)
      begin
        if(instr.randomize() with {instr.operation == LUI;instr.rd!=0;instr.immediate>=`DATA_MEM_START_ADDR_H; instr.immediate<=`DATA_MEM_END_ADDR_H;})
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
          address = instr.immediate;	
          base_reg = instr.rd;
          instr_array[i] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
        if(instr.randomize() with {instr.operation inside {LB,LH,LW,LD,LBU,LHU,LWU}; 
	                           if(address == `DATA_MEM_START_ADDR_H) instr.immediate[11] == 0; 
	                           if(address == `DATA_MEM_END_ADDR_H) instr.immediate[11] == 1; 
				   instr.rs1 == base_reg; })
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
          instr_array[i+1] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))

      end
  endfunction : load_instr_gen
//-----------------------------------------------------------------//

//------------ u_type instruction generator------------------------//
  function void u_type_instr_gen();
    for(int i=0; i<instr_count; i=i+1)
      begin
        if(instr.randomize() with {instr.instruction == U_TYPE;})
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);	  
          instr_array[i] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
      end
  endfunction : u_type_instr_gen
//-----------------------------------------------------------------//

//------------ sb_type instruction generator------------------------//
  function void sb_type_instr_gen();
    for(int i=0; i<instr_count; i=i+1)
    begin
      if(instr_count-i>5)
      begin
        if(instr.randomize() with {instr.instruction inside {SB_TYPE,U_TYPE};immediate<((instr_count-i)*4);instr.immediate>0;})
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
          instr_array[i] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
      end
      else
      begin
        if(instr.randomize() with {instr.instruction == R_TYPE;})
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
          instr_array[i] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
      end
    end
  endfunction : sb_type_instr_gen

//-----------------------------------------------------------------//

//------------ uj_type instruction generator------------------------//
  function void uj_type_instr_gen();
      for(int i=0; i<instr_count; i=i+1)
      begin
        if(instr_count-i>5)
        begin
          if(instr.randomize() with {instr.instruction inside {UJ_TYPE,U_TYPE};instr.immediate<((instr_count-i)*4);instr.immediate>0;})
          begin
            instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
            instr_array[i] = instr.IN_instruction;
          end
          else
            `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
        end
        else
        begin
          if(instr.randomize() with {instr.instruction == R_TYPE;})
          begin
            instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
            instr_array[i] = instr.IN_instruction;
          end
          else
            `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
        end
      end
  endfunction : uj_type_instr_gen
//-----------------------------------------------------------------//

//----arithematic instruction generation----------------------------------//
  function void arith_instr_gen();
    for(int i=0; i<instr_count; i++)
    begin
      if(instr.randomize() with {instr.instruction inside {R_TYPE,I_TYPE}; !(instr.operation inside {JALR,LB,LH,LW,LBU,LHU,LWU,LD});})
      begin
        instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);	  
        instr_array[i] = instr.IN_instruction;
      end
      else
        `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
    end
  endfunction : arith_instr_gen
//-----------------------------------------------------------------//



//----conditioanl branch instruction generation----------------------------------//
  function void branch_instr_gen();
    instr.UNCONDITIONAL_POSITIVE_JUMP.constraint_mode(0);
    for(int i=0; i<instr_count; i++)
    begin 
      if(instr.randomize() with { !(instr.instruction inside{S_TYPE,UJ_TYPE,INVALID_TYPE}); !(instr.operation inside{JALR,LB,LH,LW,LD,LBU,LHU,LWU});})
      begin
        instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
        if(!instr_array.exists(i))
        begin
          instr_array[i] = instr.IN_instruction;
          instr.instruction_unpack(instr.IN_instruction);
          if(instr.instruction == SB_TYPE && !instr_array.exists(i+(instr.immediate/4)) && !instr_array.exists(i+((instr.immediate+4)/4))
  		                  && !instr_array.exists(i+((instr.immediate-4)/4)) && i+(instr.immediate/4) < instr_count-1)
          begin
            b_rs1 = instr.rs1;
            b_rs2 = instr.rs2;
            b_imm = instr.immediate;
            pc = i;
            b_imm1[31:0] = -((b_imm-4));
            b_imm2[31:0] = 8;
           if(!instr.randomize() with {instr.instruction == UJ_TYPE;instr.immediate == b_imm2;})
              `uvm_error("RISCV_JUMP_SEQ",$sformatf("Randomization Failed"))
              instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
              instr_array[pc+((b_imm-4)/4)] = instr.IN_instruction;
            if(!instr.randomize() with {instr.instruction == UJ_TYPE;instr.operation == JAL;instr.immediate == b_imm1;})
              `uvm_error("RISCV_JUMP_SEQ",$sformatf("Randomization Failed"))
              instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
              instr_array[pc+(b_imm/4)] = instr.IN_instruction;
          end
          else if(instr.instruction == SB_TYPE)
          begin
            instr_array.delete(i);
            i--;
          end
        end   
      end
      else
        `uvm_error("RISCV_JUMP_SEQ",$sformatf("Randomization Failed"))
    end
  endfunction : branch_instr_gen
    

//----mem access instruction generation----------------------------------//
  
  function void mem_access_instr_gen();
      for(int i=0; i<instr_count; i=i+3)
      begin
        if(instr.randomize() with {instr.operation == LUI;instr.rd!=0;instr.immediate>=`DATA_MEM_START_ADDR_H; instr.immediate<=`DATA_MEM_END_ADDR_H;})	      
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
          address = instr.immediate;	
          base_reg = instr.rd;
          instr_array[i] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
        
        if(instr.randomize() with {instr.instruction == S_TYPE; 
	                           if(address == `DATA_MEM_START_ADDR_H) instr.immediate[11] == 0; 
	                           if(address == `DATA_MEM_END_ADDR_H) instr.immediate[11] == 1; 
				   instr.rs1 == base_reg; })
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
          instr_array[i+1] = instr.IN_instruction;
        end
          else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
    

        if(instr.randomize() with {instr.operation inside {LB,LH,LW,LD,LBU,LHU,LWU}; 
	                           if(address == `DATA_MEM_START_ADDR_H) instr.immediate[11] == 0; 
	                           if(address == `DATA_MEM_END_ADDR_H) instr.immediate[11] == 1; 
				   instr.rs1 == base_reg; })
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
	  instr_array[i+2] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))

      end

  endfunction : mem_access_instr_gen

  function void fwd_arith_instr_gen();
      base_reg = 1;
      for(int i=0; i<instr_count; i=i+2)
      begin
        if(instr.randomize() with {instr.instruction inside {R_TYPE,I_TYPE,U_TYPE};
          !(instr.operation inside{JALR,LB,LH,LW,LD,LBU,LHU,LWU});(instr.rs1==base_reg || instr.rs2==base_reg);})     
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);	
          base_reg = instr.rd;
          instr_array[i] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
        
        if(instr.randomize() with {instr.instruction inside {R_TYPE,I_TYPE,U_TYPE};
          !(instr.operation inside{JALR,LB,LH,LW,LD,LBU,LHU,LWU});(instr.rs1==base_reg || instr.rs2==base_reg);})    
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
          base_reg = instr.rd;
          instr_array[i+1] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
      end

  endfunction

  function void fwd_branch_instr_gen();
    base_reg = 1;
    instr.UNCONDITIONAL_POSITIVE_JUMP.constraint_mode(0);
    for(int i=0; i<instr_count; i++)
    begin 
      if(instr.randomize() with { !(instr.instruction inside{S_TYPE,UJ_TYPE,INVALID_TYPE});
                                  !(instr.operation inside{JALR,LB,LH,LW,LD,LBU,LHU,LWU});
                                    (instr.rs1==base_reg || instr.rs2==base_reg);})
      begin
        instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
        if(!instr_array.exists(i))
        begin
          base_reg = instr.rd;
          instr_array[i] = instr.IN_instruction;
          instr.instruction_unpack(instr.IN_instruction);
          if(instr.instruction == SB_TYPE && !instr_array.exists(i+(instr.immediate/4)) && !instr_array.exists(i+((instr.immediate+4)/4))
  		                  && !instr_array.exists(i+((instr.immediate-4)/4)) && i+(instr.immediate/4) < instr_count-1)
          begin
            b_rs1 = instr.rs1;
            b_rs2 = instr.rs2;
            b_imm = instr.immediate;
            pc = i;
            b_imm1[31:0] = -((b_imm-4));
            b_imm2[31:0] = 8;
           if(!instr.randomize() with {instr.instruction == UJ_TYPE;instr.immediate == b_imm2;})
              `uvm_error("RISCV_JUMP_SEQ",$sformatf("Randomization Failed"))
              instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
              instr_array[pc+((b_imm-4)/4)] = instr.IN_instruction;
            if(!instr.randomize() with {instr.instruction == UJ_TYPE;instr.operation == JAL;instr.immediate == b_imm1;})
              `uvm_error("RISCV_JUMP_SEQ",$sformatf("Randomization Failed"))
              instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
              instr_array[pc+(b_imm/4)] = instr.IN_instruction;
          end
          else if(instr.instruction == SB_TYPE)
          begin
            instr_array.delete(i);
            i--;
          end
        end   
      end
      else
        `uvm_error("RISCV_JUMP_SEQ",$sformatf("Randomization Failed"))
    end
 
  endfunction : fwd_branch_instr_gen



  function void fwd_load_branch_instr_gen();
   for(int i=0; i<instr_count; i=i+3)
      begin
        if(instr.randomize() with {instr.operation == LUI;instr.rd!=0;instr.immediate==`DATA_MEM_START_ADDR_H;})// instr.immediate<='h3ffff;})	      
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
          address = instr.immediate;	
          base_reg = instr.rd;
          instr_array[i] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
        
        if(instr.randomize() with {instr.operation inside {LB,LH,LW,LD,LBU,LHU,LWU}; 
	                           if(address == `DATA_MEM_START_ADDR_H) instr.immediate[11] == 0; 
	                           if(address == `DATA_MEM_END_ADDR_H) instr.immediate[11] == 1; 
				   instr.rs1 == base_reg; })
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
          base_reg = instr.rd;
	      instr_array[i+1] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
        
       if(instr.randomize() with {instr.instruction== SB_TYPE;(instr.rs1==base_reg || instr.rs2==base_reg);instr.immediate==4;})	      
       begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
	      instr_array[i+2] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
      end

  endfunction : fwd_load_branch_instr_gen


  function void fwd_store_load_instr_gen();
      for(int i=0; i<instr_count; i=i+100)
      begin
        if(instr.randomize() with {instr.operation == LUI;instr.rd!=0;instr.immediate>=`DATA_MEM_START_ADDR_H; instr.immediate<=`DATA_MEM_END_ADDR_H;})	      
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
          address = instr.immediate;	
          base_reg = instr.rd;
          instr_array[i] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
        
        for(int j=i+1;j<(i+100)||j<(instr_count);j=j+2)
        begin
          if(instr.randomize() with {instr.instruction == S_TYPE; 
	                           if(address == `DATA_MEM_START_ADDR_H) instr.immediate[11] == 0; 
	                           if(address == `DATA_MEM_END_ADDR_H) instr.immediate[11] == 1; 
				                  instr.rs1 == base_reg; })
          begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
          instr_array[j] = instr.IN_instruction;
          b_imm[11:0] = instr.immediate[11:0];
        end
          else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
    

        if(instr.randomize() with {instr.operation inside {LB,LH,LW,LD,LBU,LHU,LWU}; 
	                              instr.immediate[11:0] == b_imm[11:0]; 
				                  instr.rs1 == base_reg;
                                  instr.rd != base_reg; })
        begin
          instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
	  instr_array[j+1] = instr.IN_instruction;
        end
        else
          `uvm_error("RISCV_RANDOM_INSTR_GEN",$sformatf("Randomization Failed"))
      end
      end

  endfunction : fwd_store_load_instr_gen

  function void uncond_jump_instr_gen();
    base_reg = 0;
    for(int i=0; i<instr_count; i++)   
    begin 
      if(instr.randomize() with {instr.instruction inside {R_TYPE,UJ_TYPE};instr.immediate < instr_count*4-i*4;instr.rd != 0;})
      begin
        instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
        if(!instr_array.exists(i))
        begin
          instr_array[i] = instr.IN_instruction;
          instr.instruction_unpack(instr.IN_instruction);
          if(instr.instruction == UJ_TYPE && !instr_array.exists(i+(instr.immediate/4)) && !instr_array.exists(i+((instr.immediate+4)/4))
  		                  && !instr_array.exists(i+((instr.immediate-4)/4)) && i+(instr.immediate/4) < instr_count-1)
          begin
            b_rs1 = instr.rs1;
            b_rs2 = instr.rs2;
            b_imm = instr.immediate;
            base_reg = instr.rd;
            pc = i;
            b_imm1[31:0] = 4;
            b_imm2[31:0] = 8;
            if(!instr.randomize() with {instr.operation == JAL;instr.immediate == b_imm2;instr.rd != base_reg;})
              `uvm_error("RISCV_JUMP_SEQ",$sformatf("Randomization Failed"))
              instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
              instr_array[pc+((b_imm-4)/4)] = instr.IN_instruction;
            if(!instr.randomize() with {instr.operation == JALR; instr.rs1 == base_reg; instr.immediate == 0;})
              `uvm_error("RISCV_JUMP_SEQ",$sformatf("Randomization Failed"))
              instr.instruction_pack(instr.instruction,instr.operation,instr.csr_register,instr.IN_instruction);
              instr_array[pc+(b_imm/4)] = instr.IN_instruction;
          end
          else if(instr.operation == JAL)
          begin
            instr_array.delete(i);
            i--;
          end
        end
      end   
      else
        `uvm_error("RISCV_JUMP_SEQ",$sformatf("Randomization Failed"))
    end

  endfunction


endclass
