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
//                MISA
/////////////////////////////////////////////////////
class T_MISA_8 extends cdns_uvm_reg;

  `uvm_object_utils(T_MISA_8)
  rand uvm_reg_field EXTENTIONS;
  rand uvm_reg_field WLRL;
  rand uvm_reg_field rsvd_0;
  rand uvm_reg_field MXL;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    EXTENTIONS = fld_set[0];
    WLRL = fld_set[1];
    rsvd_0 = fld_set[2];
    MXL = fld_set[3];
  endfunction

  function new(input string name="T_MISA_8");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                marchid
/////////////////////////////////////////////////////
class T_marchid_9 extends cdns_uvm_reg;

  `uvm_object_utils(T_marchid_9)
  rand uvm_reg_field ARCHITECTURE_ID;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    ARCHITECTURE_ID = fld_set[0];
  endfunction

  function new(input string name="T_marchid_9");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mscratch
/////////////////////////////////////////////////////
class T_mscratch_10 extends cdns_uvm_reg;

  `uvm_object_utils(T_mscratch_10)
  rand uvm_reg_field MSCRATCH;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    MSCRATCH = fld_set[0];
  endfunction

  function new(input string name="T_mscratch_10");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                CSR_reg_file
/////////////////////////////////////////////////////
class T_CSR_reg_file_11 extends cdns_uvm_reg_block;

  `uvm_object_utils(T_CSR_reg_file_11)
  rand T_MISA_8 MISA;
  rand T_marchid_9 marchid;
  rand T_mscratch_10 mscratch;

  virtual function void build();
    uvm_reg  reg_set[$];
    default_map = create_map(get_name(), 'h0, 4, UVM_LITTLE_ENDIAN, 1);
    begin
       uvm_reg_config_ta ta = get_reg_config("CSR_registers.CSR_reg_file");
       build_uvm_regs(default_map, this, null, ta, reg_set);
    end
    if(! $cast(MISA, reg_set[0]))
      `uvm_error("UVM_REG", "MISA register casting error")
    if(! $cast(marchid, reg_set[1]))
      `uvm_error("UVM_REG", "marchid register casting error")
    if(! $cast(mscratch, reg_set[2]))
      `uvm_error("UVM_REG", "mscratch register casting error")

  endfunction



  function new(input string name="CSR_reg_file");
    super.new(name, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                CSR_registers
/////////////////////////////////////////////////////
class CSR_registers_t extends cdns_uvm_reg_block;

  `uvm_object_utils(CSR_registers_t)

  uvm_reg_map default_map;
  uvm_reg_map register_block;
  rand T_CSR_reg_file_11 CSR_reg_file;

  virtual function void build();
    register_block = create_map("register_block", 'h0, 4, UVM_LITTLE_ENDIAN, 1);
    default_map = register_block;
    CSR_reg_file = T_CSR_reg_file_11::type_id::create("CSR_reg_file", , get_full_name());
    CSR_reg_file.configure(this);
    CSR_reg_file.build();

    //Mapping register_block map
    CSR_reg_file.default_map.add_parent_map(register_block,'h0);
    register_block.set_submap_offset(CSR_reg_file.default_map, 'h0);
    //Apply hdl_paths
    apply_hdl_paths(this);

  endfunction



  function new(input string name="CSR_registers_t");
    super.new(name, UVM_NO_COVERAGE);
  endfunction

endclass


//*************************************************//
//Factory Methods
//*************************************************//
class reg_verifier_factory extends cdns_factory_base;
   virtual function uvm_object create(string typename, string pathname,string objectname);
      case(typename)
         "T_MISA_8": begin T_MISA_8 MISA = new(objectname); create = MISA;  end
         "T_marchid_9": begin T_marchid_9 marchid = new(objectname); create = marchid;  end
         "T_mscratch_10": begin T_mscratch_10 mscratch = new(objectname); create = mscratch;  end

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



