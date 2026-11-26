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
class T_ureg1_4 extends cdns_uvm_reg;

  `uvm_object_utils(T_ureg1_4)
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
  endfunction

  function new(input string name="T_ureg1_4");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    if (has_coverage(UVM_CVR_FIELD_VALS)) begin
      wr_fld_covg = new();
      rd_fld_covg = new();
    end
  endfunction

endclass


/////////////////////////////////////////////////////
//                rfile0
/////////////////////////////////////////////////////
class rfile0_class_type extends cdns_uvm_reg_block;

  `uvm_object_utils(rfile0_class_type)
  rand ureg0_type ureg0;
  rand T_ureg1_4 ureg1;
  rand ureg0_type ureg2;

  virtual function void build();
    uvm_reg  reg_set[$];
    default_map = create_map(get_name(), 'h400, 4, UVM_LITTLE_ENDIAN, 1);
    begin
       uvm_reg_config_ta ta = get_reg_config("APB_SUBSYTEM_regs.rfile0");
       build_uvm_regs(default_map, this, null, ta, reg_set);
    end
    if(! $cast(ureg0, reg_set[0]))
      `uvm_error("UVM_REG", "ureg0 register casting error")
    if(! $cast(ureg1, reg_set[1]))
      `uvm_error("UVM_REG", "ureg1 register casting error")
    if(! $cast(ureg2, reg_set[2]))
      `uvm_error("UVM_REG", "ureg2 register casting error")

  endfunction



  function new(input string name="rfile0");
    super.new(name, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                APB_SUBSYTEM_regs
/////////////////////////////////////////////////////
class APB_SUBSYTEM_regs_t extends cdns_uvm_reg_block;

  `uvm_object_utils(APB_SUBSYTEM_regs_t)

  uvm_reg_map default_map;
  uvm_reg_map mmap0;
  rand rfile0_class_type rfile0;

  virtual function void build();
    mmap0 = create_map("mmap0", 'h0, 4, UVM_LITTLE_ENDIAN, 1);
    default_map = mmap0;
    rfile0 = rfile0_class_type::type_id::create("rfile0", , get_full_name());
    rfile0.configure(this);
    rfile0.build();

    //Mapping mmap0 map
    rfile0.default_map.add_parent_map(mmap0,'h400);
    mmap0.set_submap_offset(rfile0.default_map, 'h400);
    set_hdl_path_root("tb_top");    //Apply hdl_paths
    apply_hdl_paths(this);

  endfunction



  function new(input string name="APB_SUBSYTEM_regs_t");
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
         "T_ureg1_4": begin T_ureg1_4 ureg1 = new(objectname); create = ureg1;  end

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



