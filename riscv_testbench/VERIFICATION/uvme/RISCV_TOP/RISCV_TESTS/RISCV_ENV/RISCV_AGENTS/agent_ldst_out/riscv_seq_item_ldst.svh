class seq_item_ldst extends uvm_sequence_item;
    
    logic [31:0]   z_im_read_data_i;
    logic [19:0] PC;
    logic reg_wr_en;
    logic [31:0] reg_wr_data;
    logic [4:0] reg_wr_addr;
    logic stall_en;
    logic stall_pipeline;
    logic [31:0] reg_data[31:0];//array to load an gpr 
    logic [31:0] base_addr;
    logic       id_ex_reg_wr_en;
    logic       id_ex_mem_wr_en;
    logic       id_ex_mem_rd_en;
    logic [4:0] id_ex_rd;
    logic [4:0] id_ex_rs1;
    logic      ex_mem_rd;
    logic      mem_wb_rd;
    logic      ex_mem_reg_wr_en;
    logic      mem_wb_reg_wr_en;
    logic [31:0] imm_val;
    logic [31:0] alu_data;
    logic [31:0] rs1_data;
    logic [31:0] mem_wb_data;
    logic [31:0] wb_data;
    logic [31:0]    z_instruction_o;
    logic [31:0] de_ld_sd_addr_o;
    logic [31:0] rd_data;

  logic [31:0] rs2_out;
   logic [1:0] fwd_a;
   logic [1:0] fwd_b;
   logic [1:0] fwd;
 
 logic ld_valid_o;
 logic sd_valid_o;
    //Data memory signals
    logic [31:0]           data_mem_read_data_i  ;
    logic                       data_mem_write_en_o   ;
    logic [31:0]           data_mem_write_data_o ;
    logic [31:0]           data_mem_write_addr_o ;
    logic [(32>>3)-1:0]      data_mem_strobe_o     ;
    logic                       data_mem_read_en_o    ;  
    logic [31:0]           data_mem_read_addr_o  ; 

    //Internal signals

     logic [31:0] instruction;
     logic [6:0]  opcode;
     logic [2:0]  func3;
     logic [31:0] imm;
     logic [4:0]  rs1;
     logic [4:0]  rs2;
     logic [4:0]  rd;

    `uvm_object_utils_begin(seq_item_ldst)
    `uvm_field_int(PC,UVM_ALL_ON)
    `uvm_field_int(reg_wr_en,UVM_ALL_ON)
    `uvm_field_int(reg_wr_data,UVM_ALL_ON)
    `uvm_field_int(base_addr,UVM_ALL_ON)
    `uvm_field_int(reg_wr_addr,UVM_ALL_ON)
    `uvm_field_int(stall_en,UVM_ALL_ON)
    `uvm_field_int(stall_pipeline,UVM_ALL_ON)
    `uvm_field_int(data_mem_read_data_i,UVM_ALL_ON)
    `uvm_field_int(data_mem_write_en_o,UVM_ALL_ON)
    `uvm_field_int(data_mem_write_data_o,UVM_ALL_ON)
    `uvm_field_int(data_mem_write_addr_o,UVM_ALL_ON)
    `uvm_field_int(data_mem_strobe_o,UVM_ALL_ON)
    `uvm_field_int(data_mem_read_en_o,UVM_ALL_ON)
    `uvm_field_int(data_mem_read_addr_o,UVM_ALL_ON)
    `uvm_field_int(rs2_out,UVM_ALL_ON)
    
    `uvm_field_int(instruction,UVM_ALL_ON)
    `uvm_field_int(opcode,UVM_ALL_ON)
    `uvm_field_int(func3,UVM_ALL_ON)
    `uvm_field_int(imm,UVM_ALL_ON)
    `uvm_field_int(imm_val,UVM_ALL_ON)
    `uvm_field_int(rs1,UVM_ALL_ON)
    `uvm_field_int(rs2,UVM_ALL_ON)
    `uvm_field_int(rd,UVM_ALL_ON)
    `uvm_field_int(id_ex_reg_wr_en,UVM_ALL_ON)
    `uvm_field_int(id_ex_mem_wr_en,UVM_ALL_ON)
    `uvm_field_int(id_ex_mem_rd_en,UVM_ALL_ON)
    `uvm_field_int(id_ex_rd,UVM_ALL_ON)
    `uvm_field_int(ld_valid_o,UVM_ALL_ON)
    `uvm_field_int(sd_valid_o,UVM_ALL_ON)
    `uvm_field_int(id_ex_rs1,UVM_ALL_ON)
    `uvm_field_int(ex_mem_rd,UVM_ALL_ON)
    `uvm_field_int(mem_wb_rd,UVM_ALL_ON)
    `uvm_field_int(ex_mem_reg_wr_en,UVM_ALL_ON)
    `uvm_field_int(mem_wb_reg_wr_en,UVM_ALL_ON)
    `uvm_field_int(alu_data,UVM_ALL_ON)
    `uvm_field_int(mem_wb_data,UVM_ALL_ON)
    `uvm_field_int(rs1_data,UVM_ALL_ON)
    `uvm_field_int(wb_data,UVM_ALL_ON)
    `uvm_field_int(z_instruction_o,UVM_ALL_ON)
    `uvm_field_int(de_ld_sd_addr_o,UVM_ALL_ON)
    `uvm_field_int(rd_data,UVM_ALL_ON)
    `uvm_field_int(fwd_a,UVM_ALL_ON)
    `uvm_field_int(fwd_b,UVM_ALL_ON)
 `uvm_object_utils_end

 //constructor 
    function new(string name = "seq_item_ldst");
        super.new(name);
    endfunction
    
endclass
