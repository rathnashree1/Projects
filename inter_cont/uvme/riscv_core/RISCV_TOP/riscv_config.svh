class riscv_config extends uvm_object;

  `uvm_object_utils(riscv_config)
	
  static logic[31:0] no_of_instructions = 0;
  string ints;
  OPERATION operation_type;
  INSTRUCTION_TYPE instruction_type;
  string str_operation;
  string str_instruction;
  logic match = 0;

  static logic [`DATA_WIDTH-1:0] reg_memory[31:0];
  static logic [31:0] instructions_executed_count = 0;
  static logic [31:0] out_instr_count = 0;
  
  static logic [`DATA_WIDTH-1:0] data_array[int];
  static logic  [7:0] instr_memory[`INST_MEM_START_ADDR_H:`INST_MEM_END_ADDR_H];
  static logic  [7:0] data_memory [`DATA_MEM_START_ADDR_H:`DATA_MEM_END_ADDR_H];  

  function void post_randomize();
  begin
    for(int i=`DATA_MEM_START_ADDR_H;i<=`DATA_MEM_END_ADDR_H;i++)
    begin
      data_memory[i] =  $random;//$urandom_range(1,2^64);
    end
    //In 0th register we can't write any data RTL will fix the data as zero.
    //In each register an incremental data will be written.
    reg_memory[0] = 0;
    for(int i=1;i<=31;i++)
    begin
      reg_memory[i] = $random;
      `uvm_info("RISCV_CONFIG",$sformatf(" REGISTER_%0d initial_value = 0x%0h ",i,reg_memory[i]),UVM_DEBUG)
    end
    
    if($value$plusargs("NO_OF_INSTRUCTIONS=%d",no_of_instructions))
    begin
      `uvm_info("RISCV_CONFIG",$sformatf(" NO_OF_INSTRUCTIONS TO BE DRIVEN=%0d ",no_of_instructions),UVM_NONE)
    end
    else
    begin
      no_of_instructions = 1020;
    end

    if($value$plusargs("OPERATION_TYPE=%s",str_operation))
    begin
      `uvm_info("RISCV_CONFIG",$sformatf(" OPERATION_TYPE=%0s ",str_operation),UVM_NONE)
      operation_type = operation_type.first();
      do 
      begin
        if (operation_type.name() == str_operation) 
        begin
          match = 1;
          break;
        end
        else 
        begin
          operation_type = operation_type.next();
        end
      end while (operation_type.first() != operation_type);
      if (match == 0)
      begin
        `uvm_error("RISCV_CONFIG", $sformatf(" OPERATION_TYPE %s INVALID ",str_operation))
      end
    end
  
  end
  endfunction
	
endclass
