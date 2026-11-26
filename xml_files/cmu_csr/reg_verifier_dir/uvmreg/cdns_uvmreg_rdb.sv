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
//                base_clock_even_enable_register
/////////////////////////////////////////////////////
class T_base_div_reg_1_6 extends cdns_uvm_reg;

  `uvm_object_utils(T_base_div_reg_1_6)
  rand uvm_reg_field field;
  rand uvm_reg_field rsvd;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    field = fld_set[0];
    rsvd = fld_set[1];
  endfunction

  function new(input string name="T_base_div_reg_1_6");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                clock_domain_active_status_reg
/////////////////////////////////////////////////////
class T_clock_domain_active_status_reg_7 extends cdns_uvm_reg;

  `uvm_object_utils(T_clock_domain_active_status_reg_7)
  rand uvm_reg_field field;
  rand uvm_reg_field rsvd;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    field = fld_set[0];
    rsvd = fld_set[1];
  endfunction

  function new(input string name="T_clock_domain_active_status_reg_7");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                Cmu_reg_file
/////////////////////////////////////////////////////
class T_Cmu_reg_file_8 extends cdns_uvm_reg_block;

  `uvm_object_utils(T_Cmu_reg_file_8)
  rand T_base_div_reg_1_6 base_clock_even_enable_register;
  rand T_base_div_reg_1_6 base_clock_odd_enable_register;
  rand T_base_div_reg_1_6 base_div_reg_1;
  rand T_base_div_reg_1_6 base_div_reg_10;
  rand T_base_div_reg_1_6 base_div_reg_11;
  rand T_base_div_reg_1_6 base_div_reg_12;
  rand T_base_div_reg_1_6 base_div_reg_13;
  rand T_base_div_reg_1_6 base_div_reg_14;
  rand T_base_div_reg_1_6 base_div_reg_15;
  rand T_base_div_reg_1_6 base_div_reg_16;
  rand T_base_div_reg_1_6 base_div_reg_2;
  rand T_base_div_reg_1_6 base_div_reg_3;
  rand T_base_div_reg_1_6 base_div_reg_4;
  rand T_base_div_reg_1_6 base_div_reg_5;
  rand T_base_div_reg_1_6 base_div_reg_6;
  rand T_base_div_reg_1_6 base_div_reg_7;
  rand T_base_div_reg_1_6 base_div_reg_8;
  rand T_base_div_reg_1_6 base_div_reg_9;
  rand T_base_div_reg_1_6 clock_domain_active_reg;
  rand T_clock_domain_active_status_reg_7 clock_domain_active_status_reg;
  rand T_clock_domain_active_status_reg_7 clock_domain_cmd_status_reg;
  rand T_base_div_reg_1_6 clock_domain_force_wakeup_reg;
  rand T_base_div_reg_1_6 clock_domain_gate_reg;
  rand T_clock_domain_active_status_reg_7 clock_domain_inactive_status_reg;
  rand T_base_div_reg_1_6 clock_domain_power_down_reg;
  rand T_base_div_reg_1_6 clock_domain_power_save_reg;
  rand T_clock_domain_active_status_reg_7 clock_domain_power_save_status_reg;
  rand T_base_div_reg_1_6 clock_domain_wakeup_delay_1;
  rand T_base_div_reg_1_6 clock_domain_wakeup_delay_10;
  rand T_base_div_reg_1_6 clock_domain_wakeup_delay_11;
  rand T_base_div_reg_1_6 clock_domain_wakeup_delay_12;
  rand T_base_div_reg_1_6 clock_domain_wakeup_delay_13;
  rand T_base_div_reg_1_6 clock_domain_wakeup_delay_14;
  rand T_base_div_reg_1_6 clock_domain_wakeup_delay_15;
  rand T_base_div_reg_1_6 clock_domain_wakeup_delay_16;
  rand T_base_div_reg_1_6 clock_domain_wakeup_delay_2;
  rand T_base_div_reg_1_6 clock_domain_wakeup_delay_3;
  rand T_base_div_reg_1_6 clock_domain_wakeup_delay_4;
  rand T_base_div_reg_1_6 clock_domain_wakeup_delay_5;
  rand T_base_div_reg_1_6 clock_domain_wakeup_delay_6;
  rand T_base_div_reg_1_6 clock_domain_wakeup_delay_7;
  rand T_base_div_reg_1_6 clock_domain_wakeup_delay_8;
  rand T_base_div_reg_1_6 clock_domain_wakeup_delay_9;
  rand T_base_div_reg_1_6 config_clock_register;
  rand T_base_div_reg_1_6 prescaler_register1;
  rand T_base_div_reg_1_6 prescaler_register10;
  rand T_base_div_reg_1_6 prescaler_register11;
  rand T_base_div_reg_1_6 prescaler_register12;
  rand T_base_div_reg_1_6 prescaler_register13;
  rand T_base_div_reg_1_6 prescaler_register14;
  rand T_base_div_reg_1_6 prescaler_register15;
  rand T_base_div_reg_1_6 prescaler_register16;
  rand T_base_div_reg_1_6 prescaler_register2;
  rand T_base_div_reg_1_6 prescaler_register3;
  rand T_base_div_reg_1_6 prescaler_register4;
  rand T_base_div_reg_1_6 prescaler_register5;
  rand T_base_div_reg_1_6 prescaler_register6;
  rand T_base_div_reg_1_6 prescaler_register7;
  rand T_base_div_reg_1_6 prescaler_register8;
  rand T_base_div_reg_1_6 prescaler_register9;
  rand T_base_div_reg_1_6 reset_gen_reg;
  rand T_base_div_reg_1_6 source_clock_active;
  rand T_clock_domain_active_status_reg_7 source_clock_active_status;

  virtual function void build();
    uvm_reg  reg_set[$];
    default_map = create_map(get_name(), 'h0, 4, UVM_LITTLE_ENDIAN, 1);
    begin
       uvm_reg_config_ta ta = get_reg_config("CMU_CSR.Cmu_reg_file");
       build_uvm_regs(default_map, this, null, ta, reg_set);
    end
    if(! $cast(base_clock_even_enable_register, reg_set[0]))
      `uvm_error("UVM_REG", "base_clock_even_enable_register register casting error")
    if(! $cast(base_clock_odd_enable_register, reg_set[1]))
      `uvm_error("UVM_REG", "base_clock_odd_enable_register register casting error")
    if(! $cast(base_div_reg_1, reg_set[2]))
      `uvm_error("UVM_REG", "base_div_reg_1 register casting error")
    if(! $cast(base_div_reg_10, reg_set[3]))
      `uvm_error("UVM_REG", "base_div_reg_10 register casting error")
    if(! $cast(base_div_reg_11, reg_set[4]))
      `uvm_error("UVM_REG", "base_div_reg_11 register casting error")
    if(! $cast(base_div_reg_12, reg_set[5]))
      `uvm_error("UVM_REG", "base_div_reg_12 register casting error")
    if(! $cast(base_div_reg_13, reg_set[6]))
      `uvm_error("UVM_REG", "base_div_reg_13 register casting error")
    if(! $cast(base_div_reg_14, reg_set[7]))
      `uvm_error("UVM_REG", "base_div_reg_14 register casting error")
    if(! $cast(base_div_reg_15, reg_set[8]))
      `uvm_error("UVM_REG", "base_div_reg_15 register casting error")
    if(! $cast(base_div_reg_16, reg_set[9]))
      `uvm_error("UVM_REG", "base_div_reg_16 register casting error")
    if(! $cast(base_div_reg_2, reg_set[10]))
      `uvm_error("UVM_REG", "base_div_reg_2 register casting error")
    if(! $cast(base_div_reg_3, reg_set[11]))
      `uvm_error("UVM_REG", "base_div_reg_3 register casting error")
    if(! $cast(base_div_reg_4, reg_set[12]))
      `uvm_error("UVM_REG", "base_div_reg_4 register casting error")
    if(! $cast(base_div_reg_5, reg_set[13]))
      `uvm_error("UVM_REG", "base_div_reg_5 register casting error")
    if(! $cast(base_div_reg_6, reg_set[14]))
      `uvm_error("UVM_REG", "base_div_reg_6 register casting error")
    if(! $cast(base_div_reg_7, reg_set[15]))
      `uvm_error("UVM_REG", "base_div_reg_7 register casting error")
    if(! $cast(base_div_reg_8, reg_set[16]))
      `uvm_error("UVM_REG", "base_div_reg_8 register casting error")
    if(! $cast(base_div_reg_9, reg_set[17]))
      `uvm_error("UVM_REG", "base_div_reg_9 register casting error")
    if(! $cast(clock_domain_active_reg, reg_set[18]))
      `uvm_error("UVM_REG", "clock_domain_active_reg register casting error")
    if(! $cast(clock_domain_active_status_reg, reg_set[19]))
      `uvm_error("UVM_REG", "clock_domain_active_status_reg register casting error")
    if(! $cast(clock_domain_cmd_status_reg, reg_set[20]))
      `uvm_error("UVM_REG", "clock_domain_cmd_status_reg register casting error")
    if(! $cast(clock_domain_force_wakeup_reg, reg_set[21]))
      `uvm_error("UVM_REG", "clock_domain_force_wakeup_reg register casting error")
    if(! $cast(clock_domain_gate_reg, reg_set[22]))
      `uvm_error("UVM_REG", "clock_domain_gate_reg register casting error")
    if(! $cast(clock_domain_inactive_status_reg, reg_set[23]))
      `uvm_error("UVM_REG", "clock_domain_inactive_status_reg register casting error")
    if(! $cast(clock_domain_power_down_reg, reg_set[24]))
      `uvm_error("UVM_REG", "clock_domain_power_down_reg register casting error")
    if(! $cast(clock_domain_power_save_reg, reg_set[25]))
      `uvm_error("UVM_REG", "clock_domain_power_save_reg register casting error")
    if(! $cast(clock_domain_power_save_status_reg, reg_set[26]))
      `uvm_error("UVM_REG", "clock_domain_power_save_status_reg register casting error")
    if(! $cast(clock_domain_wakeup_delay_1, reg_set[27]))
      `uvm_error("UVM_REG", "clock_domain_wakeup_delay_1 register casting error")
    if(! $cast(clock_domain_wakeup_delay_10, reg_set[28]))
      `uvm_error("UVM_REG", "clock_domain_wakeup_delay_10 register casting error")
    if(! $cast(clock_domain_wakeup_delay_11, reg_set[29]))
      `uvm_error("UVM_REG", "clock_domain_wakeup_delay_11 register casting error")
    if(! $cast(clock_domain_wakeup_delay_12, reg_set[30]))
      `uvm_error("UVM_REG", "clock_domain_wakeup_delay_12 register casting error")
    if(! $cast(clock_domain_wakeup_delay_13, reg_set[31]))
      `uvm_error("UVM_REG", "clock_domain_wakeup_delay_13 register casting error")
    if(! $cast(clock_domain_wakeup_delay_14, reg_set[32]))
      `uvm_error("UVM_REG", "clock_domain_wakeup_delay_14 register casting error")
    if(! $cast(clock_domain_wakeup_delay_15, reg_set[33]))
      `uvm_error("UVM_REG", "clock_domain_wakeup_delay_15 register casting error")
    if(! $cast(clock_domain_wakeup_delay_16, reg_set[34]))
      `uvm_error("UVM_REG", "clock_domain_wakeup_delay_16 register casting error")
    if(! $cast(clock_domain_wakeup_delay_2, reg_set[35]))
      `uvm_error("UVM_REG", "clock_domain_wakeup_delay_2 register casting error")
    if(! $cast(clock_domain_wakeup_delay_3, reg_set[36]))
      `uvm_error("UVM_REG", "clock_domain_wakeup_delay_3 register casting error")
    if(! $cast(clock_domain_wakeup_delay_4, reg_set[37]))
      `uvm_error("UVM_REG", "clock_domain_wakeup_delay_4 register casting error")
    if(! $cast(clock_domain_wakeup_delay_5, reg_set[38]))
      `uvm_error("UVM_REG", "clock_domain_wakeup_delay_5 register casting error")
    if(! $cast(clock_domain_wakeup_delay_6, reg_set[39]))
      `uvm_error("UVM_REG", "clock_domain_wakeup_delay_6 register casting error")
    if(! $cast(clock_domain_wakeup_delay_7, reg_set[40]))
      `uvm_error("UVM_REG", "clock_domain_wakeup_delay_7 register casting error")
    if(! $cast(clock_domain_wakeup_delay_8, reg_set[41]))
      `uvm_error("UVM_REG", "clock_domain_wakeup_delay_8 register casting error")
    if(! $cast(clock_domain_wakeup_delay_9, reg_set[42]))
      `uvm_error("UVM_REG", "clock_domain_wakeup_delay_9 register casting error")
    if(! $cast(config_clock_register, reg_set[43]))
      `uvm_error("UVM_REG", "config_clock_register register casting error")
    if(! $cast(prescaler_register1, reg_set[44]))
      `uvm_error("UVM_REG", "prescaler_register1 register casting error")
    if(! $cast(prescaler_register10, reg_set[45]))
      `uvm_error("UVM_REG", "prescaler_register10 register casting error")
    if(! $cast(prescaler_register11, reg_set[46]))
      `uvm_error("UVM_REG", "prescaler_register11 register casting error")
    if(! $cast(prescaler_register12, reg_set[47]))
      `uvm_error("UVM_REG", "prescaler_register12 register casting error")
    if(! $cast(prescaler_register13, reg_set[48]))
      `uvm_error("UVM_REG", "prescaler_register13 register casting error")
    if(! $cast(prescaler_register14, reg_set[49]))
      `uvm_error("UVM_REG", "prescaler_register14 register casting error")
    if(! $cast(prescaler_register15, reg_set[50]))
      `uvm_error("UVM_REG", "prescaler_register15 register casting error")
    if(! $cast(prescaler_register16, reg_set[51]))
      `uvm_error("UVM_REG", "prescaler_register16 register casting error")
    if(! $cast(prescaler_register2, reg_set[52]))
      `uvm_error("UVM_REG", "prescaler_register2 register casting error")
    if(! $cast(prescaler_register3, reg_set[53]))
      `uvm_error("UVM_REG", "prescaler_register3 register casting error")
    if(! $cast(prescaler_register4, reg_set[54]))
      `uvm_error("UVM_REG", "prescaler_register4 register casting error")
    if(! $cast(prescaler_register5, reg_set[55]))
      `uvm_error("UVM_REG", "prescaler_register5 register casting error")
    if(! $cast(prescaler_register6, reg_set[56]))
      `uvm_error("UVM_REG", "prescaler_register6 register casting error")
    if(! $cast(prescaler_register7, reg_set[57]))
      `uvm_error("UVM_REG", "prescaler_register7 register casting error")
    if(! $cast(prescaler_register8, reg_set[58]))
      `uvm_error("UVM_REG", "prescaler_register8 register casting error")
    if(! $cast(prescaler_register9, reg_set[59]))
      `uvm_error("UVM_REG", "prescaler_register9 register casting error")
    if(! $cast(reset_gen_reg, reg_set[60]))
      `uvm_error("UVM_REG", "reset_gen_reg register casting error")
    if(! $cast(source_clock_active, reg_set[61]))
      `uvm_error("UVM_REG", "source_clock_active register casting error")
    if(! $cast(source_clock_active_status, reg_set[62]))
      `uvm_error("UVM_REG", "source_clock_active_status register casting error")

  endfunction



  function new(input string name="Cmu_reg_file");
    super.new(name, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                CMU_CSR
/////////////////////////////////////////////////////
class CMU_CSR_t extends cdns_uvm_reg_block;

  `uvm_object_utils(CMU_CSR_t)

  uvm_reg_map default_map;
  uvm_reg_map register_block;
  rand T_Cmu_reg_file_8 Cmu_reg_file;

  virtual function void build();
    register_block = create_map("register_block", 'h0, 4, UVM_LITTLE_ENDIAN, 1);
    default_map = register_block;
    Cmu_reg_file = T_Cmu_reg_file_8::type_id::create("Cmu_reg_file", , get_full_name());
    Cmu_reg_file.configure(this);
    Cmu_reg_file.build();

    //Mapping register_block map
    Cmu_reg_file.default_map.add_parent_map(register_block,'h0);
    register_block.set_submap_offset(Cmu_reg_file.default_map, 'h0);
    //Apply hdl_paths
    apply_hdl_paths(this);

  endfunction



  function new(input string name="CMU_CSR_t");
    super.new(name, UVM_NO_COVERAGE);
  endfunction

endclass


//*************************************************//
//Factory Methods
//*************************************************//
class reg_verifier_factory extends cdns_factory_base;
   virtual function uvm_object create(string typename, string pathname,string objectname);
      case(typename)
         "T_base_div_reg_1_6": begin T_base_div_reg_1_6 base_clock_even_enable_register = new(objectname); create = base_clock_even_enable_register;  end
         "T_clock_domain_active_status_reg_7": begin T_clock_domain_active_status_reg_7 clock_domain_active_status_reg = new(objectname); create = clock_domain_active_status_reg;  end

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



