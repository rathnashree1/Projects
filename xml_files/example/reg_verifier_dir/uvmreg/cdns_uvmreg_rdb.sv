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
//                INTR
/////////////////////////////////////////////////////
class T_INTR_4 extends cdns_uvm_reg;

  `uvm_object_utils(T_INTR_4)
  rand uvm_reg_field status;
  rand uvm_reg_field mask;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    status = fld_set[0];
    mask = fld_set[1];
  endfunction

  function new(input string name="T_INTR_4");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                dma_reg_file
/////////////////////////////////////////////////////
class T_dma_reg_file_5 extends cdns_uvm_reg_block;

  `uvm_object_utils(T_dma_reg_file_5)
  rand T_INTR_4 INTR;

  virtual function void build();
    uvm_reg  reg_set[$];
    default_map = create_map(get_name(), 'h0, 4, UVM_LITTLE_ENDIAN, 1);
    begin
       uvm_reg_config_ta ta = get_reg_config("dma.dma_reg_file");
       build_uvm_regs(default_map, this, null, ta, reg_set);
    end
    if(! $cast(INTR, reg_set[0]))
      `uvm_error("UVM_REG", "INTR register casting error")

  endfunction



  function new(input string name="dma_reg_file");
    super.new(name, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                dma
/////////////////////////////////////////////////////
class dma_t extends cdns_uvm_reg_block;

  `uvm_object_utils(dma_t)

  uvm_reg_map default_map;
  uvm_reg_map register_block;
  rand T_dma_reg_file_5 dma_reg_file;

  virtual function void build();
    register_block = create_map("register_block", 'h0, 4, UVM_LITTLE_ENDIAN, 1);
    default_map = register_block;
    dma_reg_file = T_dma_reg_file_5::type_id::create("dma_reg_file", , get_full_name());
    dma_reg_file.configure(this);
    dma_reg_file.build();

    //Mapping register_block map
    dma_reg_file.default_map.add_parent_map(register_block,'h0);
    register_block.set_submap_offset(dma_reg_file.default_map, 'h0);
    //Apply hdl_paths
    apply_hdl_paths(this);

  endfunction



  function new(input string name="dma_t");
    super.new(name, UVM_NO_COVERAGE);
  endfunction

endclass


//*************************************************//
//Factory Methods
//*************************************************//
class reg_verifier_factory extends cdns_factory_base;
   virtual function uvm_object create(string typename, string pathname,string objectname);
      case(typename)
         "T_INTR_4": begin T_INTR_4 INTR = new(objectname); create = INTR;  end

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



