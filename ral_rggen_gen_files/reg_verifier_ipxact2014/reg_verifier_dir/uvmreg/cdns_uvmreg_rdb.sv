//*************************************************************//
//   ** File Generated Automatically
//   ** Please donot edit manually
//*************************************************************//


package my_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import cdns_uvmreg_utils_pkg::*;

  bit no_factory = 0; 

/////////////////////////////////////////////////////
//                ureg0
/////////////////////////////////////////////////////
class ureg0_type extends cdns_uvm_reg;

  `uvm_object_utils(ureg0_type)
  rand uvm_reg_field destination;
  rand uvm_reg_field frame_kind;
  rand uvm_reg_field rsvd;
  
  covergroup wr_fld_covg;
    destination: coverpoint destination.value[13:0];
    frame_kind: coverpoint frame_kind.value[1:0];
    rsvd: coverpoint rsvd.value[15:0];
  endgroup
  covergroup rd_fld_covg;
    destination: coverpoint destination.value[13:0];
    frame_kind: coverpoint frame_kind.value[1:0];
    rsvd: coverpoint rsvd.value[15:0];
  endgroup

  protected virtual function void sample(uvm_reg_data_t data, uvm_reg_data_t byte_en, bit is_read, uvm_reg_map map);
    super.sample(data, byte_en, is_read, map);
    if (get_coverage(UVM_CVR_FIELD_VALS)) begin
      if(!is_read) begin
          wr_fld_covg.sample();
      end
      if(is_read) begin
          rd_fld_covg.sample();
      end
    end
  endfunction

  virtual function void sample_values();
    super.sample_values();
    if (get_coverage(UVM_CVR_FIELD_VALS)) begin
      wr_fld_covg.sample();
      rd_fld_covg.sample();
    end
  endfunction

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    destination = fld_set[0];
    frame_kind = fld_set[1];
    rsvd = fld_set[2];
    set_reset('hFFFF, "SOFT");
  endfunction

  function new(input string name="ureg0_type");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    if (has_coverage(UVM_CVR_FIELD_VALS)) begin
      wr_fld_covg = new();
      rd_fld_covg = new();
    end
  endfunction

endclass


/////////////////////////////////////////////////////
//                ureg1
/////////////////////////////////////////////////////
class ureg1_type extends cdns_uvm_reg;

  `uvm_object_utils(ureg1_type)
  rand uvm_reg_field destination;
  rand uvm_reg_field frame_kind;
  rand uvm_reg_field rsvd;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    destination = fld_set[0];
    frame_kind = fld_set[1];
    rsvd = fld_set[2];
  endfunction

  function new(input string name="ureg1_type");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                ureg2
/////////////////////////////////////////////////////
class ureg2_type extends cdns_uvm_reg;

  `uvm_object_utils(ureg2_type)
  rand uvm_reg_field destination;
  rand uvm_reg_field frame_kind;
  rand uvm_reg_field rsvd;
  
  covergroup wr_fld_covg;
    destination: coverpoint destination.value[13:0];
    frame_kind: coverpoint frame_kind.value[1:0];
  endgroup
  covergroup rd_fld_covg;
    destination: coverpoint destination.value[13:0];
    frame_kind: coverpoint frame_kind.value[1:0];
  endgroup

  protected virtual function void sample(uvm_reg_data_t data, uvm_reg_data_t byte_en, bit is_read, uvm_reg_map map);
    super.sample(data, byte_en, is_read, map);
    if (get_coverage(UVM_CVR_FIELD_VALS)) begin
      if(!is_read) begin
          wr_fld_covg.sample();
      end
      if(is_read) begin
          rd_fld_covg.sample();
      end
    end
  endfunction

  virtual function void sample_values();
    super.sample_values();
    if (get_coverage(UVM_CVR_FIELD_VALS)) begin
      wr_fld_covg.sample();
      rd_fld_covg.sample();
    end
  endfunction

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    destination = fld_set[0];
    frame_kind = fld_set[1];
    rsvd = fld_set[2];
  endfunction

  function new(input string name="ureg2_type");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    if (has_coverage(UVM_CVR_FIELD_VALS)) begin
      wr_fld_covg = new();
      rd_fld_covg = new();
    end
  endfunction

endclass


/////////////////////////////////////////////////////
//                ureg3
/////////////////////////////////////////////////////
class ureg3_type extends cdns_uvm_reg;

  `uvm_object_utils(ureg3_type)
  rand uvm_reg_field destination;
  rand uvm_reg_field frame_kind;
  
  covergroup wr_fld_covg;
    destination: coverpoint destination.value[13:0];
    frame_kind: coverpoint frame_kind.value[1:0];
  endgroup
  covergroup rd_fld_covg;
    destination: coverpoint destination.value[13:0];
    frame_kind: coverpoint frame_kind.value[1:0];
  endgroup

  protected virtual function void sample(uvm_reg_data_t data, uvm_reg_data_t byte_en, bit is_read, uvm_reg_map map);
    super.sample(data, byte_en, is_read, map);
    if (get_coverage(UVM_CVR_FIELD_VALS)) begin
      if(!is_read) begin
          wr_fld_covg.sample();
      end
      if(is_read) begin
          rd_fld_covg.sample();
      end
    end
  endfunction

  virtual function void sample_values();
    super.sample_values();
    if (get_coverage(UVM_CVR_FIELD_VALS)) begin
      wr_fld_covg.sample();
      rd_fld_covg.sample();
    end
  endfunction

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    destination = fld_set[0];
    frame_kind = fld_set[1];
  endfunction

  function new(input string name="ureg3_type");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    if (has_coverage(UVM_CVR_FIELD_VALS)) begin
      wr_fld_covg = new();
      rd_fld_covg = new();
    end
  endfunction

endclass


/////////////////////////////////////////////////////
//                ureg4
/////////////////////////////////////////////////////
class ureg4_type extends cdns_uvm_reg;

  `uvm_object_utils(ureg4_type)
  rand uvm_reg_field destination;
  rand uvm_reg_field frame_kind;
  
  covergroup wr_fld_covg;
    destination: coverpoint destination.value[13:0];
    frame_kind: coverpoint frame_kind.value[1:0];
  endgroup
  covergroup rd_fld_covg;
    destination: coverpoint destination.value[13:0];
    frame_kind: coverpoint frame_kind.value[1:0];
  endgroup

  protected virtual function void sample(uvm_reg_data_t data, uvm_reg_data_t byte_en, bit is_read, uvm_reg_map map);
    super.sample(data, byte_en, is_read, map);
    if (get_coverage(UVM_CVR_FIELD_VALS)) begin
      if(!is_read) begin
          wr_fld_covg.sample();
      end
      if(is_read) begin
          rd_fld_covg.sample();
      end
    end
  endfunction

  virtual function void sample_values();
    super.sample_values();
    if (get_coverage(UVM_CVR_FIELD_VALS)) begin
      wr_fld_covg.sample();
      rd_fld_covg.sample();
    end
  endfunction

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    destination = fld_set[0];
    frame_kind = fld_set[1];
  endfunction

  function new(input string name="ureg4_type");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    if (has_coverage(UVM_CVR_FIELD_VALS)) begin
      wr_fld_covg = new();
      rd_fld_covg = new();
    end
  endfunction

endclass


//////////////////////////////////////////////////////
//              mmap0_mem 
//////////////////////////////////////////////////////
class T_mem_6 extends uvm_mem;

  `uvm_object_utils(T_mem_6) 

  function new(input string name="mmap0_mem");
    super.new(name, 'h1, 64, "RW", UVM_NO_COVERAGE);
  endfunction

endclass



/////////////////////////////////////////////////////
//                mmap0_rfile0
/////////////////////////////////////////////////////
class rfile0_type extends cdns_uvm_reg_block;

  `uvm_object_utils(rfile0_type)
  rand ureg0_type ureg0;
  rand ureg1_type ureg1;
  rand ureg2_type ureg2;
  rand ureg3_type ureg3;
  rand ureg4_type ureg4;



  virtual function void build();
    uvm_reg  reg_set[$];
    string config_path = get_hier_path();
    default_map = create_map(get_name(), `UVM_REG_ADDR_WIDTH'h0, 4, UVM_LITTLE_ENDIAN, 1);
    begin
       uvm_reg_config_ta ta = get_reg_config({"APB_SUBSYTEM_regs", config_path});
       build_uvm_regs(default_map, this, null, ta, reg_set);
    end
    if(! $cast(ureg0, reg_set[0]))
      `uvm_error("UVM_REG", "ureg0 register casting error")
    if(! $cast(ureg1, reg_set[1]))
      `uvm_error("UVM_REG", "ureg1 register casting error")
    if(! $cast(ureg2, reg_set[2]))
      `uvm_error("UVM_REG", "ureg2 register casting error")
    if(! $cast(ureg3, reg_set[3]))
      `uvm_error("UVM_REG", "ureg3 register casting error")
    if(! $cast(ureg4, reg_set[4]))
      `uvm_error("UVM_REG", "ureg4 register casting error")

  endfunction

  function new(input string name="mmap0_rfile0");
    super.new(name, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                APB_SUBSYTEM_regs
/////////////////////////////////////////////////////
class APB_SUBSYTEM_regs_vendor_ipxactconsortium_org_library_uvm_reg_ex_version_1_4 extends cdns_uvm_reg_block;

  `uvm_object_utils(APB_SUBSYTEM_regs_vendor_ipxactconsortium_org_library_uvm_reg_ex_version_1_4)

  uvm_reg_map default_map;
  uvm_reg_map mmap0;
  rand T_mem_6 mmap0_mem;
  rand rfile0_type mmap0_rfile0;

  virtual function void build();
    mmap0 = create_map("mmap0", `UVM_REG_ADDR_WIDTH'h0, 8, UVM_LITTLE_ENDIAN, 1);
    default_map = mmap0;
    mmap0_mem = T_mem_6::type_id::create("mmap0_mem");
    mmap0_mem.configure(this, "mmap0_mem");
    mmap0_rfile0 = rfile0_type::type_id::create("mmap0_rfile0", , get_full_name());
    mmap0_rfile0.configure(this);
    mmap0_rfile0.build();

    //Mapping mmap0 map
    mmap0.add_mem(mmap0_mem, `UVM_REG_ADDR_WIDTH'h100);
    mmap0_rfile0.default_map.add_parent_map(mmap0,`UVM_REG_ADDR_WIDTH'h0);
    mmap0.set_submap_offset(mmap0_rfile0.default_map, `UVM_REG_ADDR_WIDTH'h0);
    //Apply hdl_paths
    apply_hdl_paths(this);

  endfunction



  function new(input string name="APB_SUBSYTEM_regs");
    super.new(name, UVM_NO_COVERAGE);
  endfunction

endclass


//*************************************************//
//Factory Methods
//*************************************************//
class reg_verifier_factory extends cdns_factory_base;
   virtual function uvm_object create(string typename, string pathname,string objectname);
      case(typename)
         "ureg0_type": begin ureg0_type ureg0 = new(objectname); create = ureg0;  end
         "ureg1_type": begin ureg1_type ureg1 = new(objectname); create = ureg1;  end
         "ureg2_type": begin ureg2_type ureg2 = new(objectname); create = ureg2;  end
         "ureg3_type": begin ureg3_type ureg3 = new(objectname); create = ureg3;  end
         "ureg4_type": begin ureg4_type ureg4 = new(objectname); create = ureg4;  end

      endcase
   endfunction
endclass


//get_factory() function to select the factory
function automatic cdns_factory_base get_factory(bit no_factory);
   static cdns_factory_base factory;
   if(factory == null) begin
      if(no_factory == 1) begin
         reg_verifier_factory rv_factory = new;
         factory = rv_factory;
      end
      else begin
         uvm_factory_proxy rv_factory = new;
         factory = rv_factory;
      end
   end
   cdns_uvmreg_utils_pkg::factory=factory;


   return factory;
endfunction
cdns_factory_base factory = get_factory(no_factory);

endpackage



