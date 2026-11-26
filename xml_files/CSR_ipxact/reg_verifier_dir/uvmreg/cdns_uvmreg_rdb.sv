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
//                DATA_MEM_MAX_ADDR
/////////////////////////////////////////////////////
class T_DATA_MEM_MAX_ADDR_146 extends cdns_uvm_reg;

  `uvm_object_utils(T_DATA_MEM_MAX_ADDR_146)
  rand uvm_reg_field data_mem_max_addr;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    data_mem_max_addr = fld_set[0];
  endfunction

  function new(input string name="T_DATA_MEM_MAX_ADDR_146");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                MISA
/////////////////////////////////////////////////////
class T_MISA_133 extends cdns_uvm_reg;

  `uvm_object_utils(T_MISA_133)
  rand uvm_reg_field EXTENSIONS;
  rand uvm_reg_field WLRL;
  rand uvm_reg_field MXL;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    EXTENSIONS = fld_set[0];
    WLRL = fld_set[1];
    MXL = fld_set[2];
  endfunction

  function new(input string name="T_MISA_133");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                marchid
/////////////////////////////////////////////////////
class T_marchid_134 extends cdns_uvm_reg;

  `uvm_object_utils(T_marchid_134)
  rand uvm_reg_field ARCHITECTURE_ID;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    ARCHITECTURE_ID = fld_set[0];
  endfunction

  function new(input string name="T_marchid_134");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mcause
/////////////////////////////////////////////////////
class T_mcause_153 extends cdns_uvm_reg;

  `uvm_object_utils(T_mcause_153)
  rand uvm_reg_field excode;
  rand uvm_reg_field reserved;
  rand uvm_reg_field mpil;
  rand uvm_reg_field reserveed;
  rand uvm_reg_field mpie;
  rand uvm_reg_field mpp;
  rand uvm_reg_field minhv;
  rand uvm_reg_field interrupt;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    excode = fld_set[0];
    reserved = fld_set[1];
    mpil = fld_set[2];
    reserveed = fld_set[3];
    mpie = fld_set[4];
    mpp = fld_set[5];
    minhv = fld_set[6];
    interrupt = fld_set[7];
  endfunction

  function new(input string name="T_mcause_153");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mcounteren
/////////////////////////////////////////////////////
class T_mcounteren_148 extends cdns_uvm_reg;

  `uvm_object_utils(T_mcounteren_148)
  rand uvm_reg_field CY;
  rand uvm_reg_field TM;
  rand uvm_reg_field IR;
  rand uvm_reg_field HPM3;
  rand uvm_reg_field HPM4;
  rand uvm_reg_field HPM5;
  rand uvm_reg_field reserveeeed;
  rand uvm_reg_field HPM29;
  rand uvm_reg_field HPM30;
  rand uvm_reg_field HPM31;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    CY = fld_set[0];
    TM = fld_set[1];
    IR = fld_set[2];
    HPM3 = fld_set[3];
    HPM4 = fld_set[4];
    HPM5 = fld_set[5];
    reserveeeed = fld_set[6];
    HPM29 = fld_set[7];
    HPM30 = fld_set[8];
    HPM31 = fld_set[9];
  endfunction

  function new(input string name="T_mcounteren_148");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mcountinhibit
/////////////////////////////////////////////////////
class T_mcountinhibit_152 extends cdns_uvm_reg;

  `uvm_object_utils(T_mcountinhibit_152)
  rand uvm_reg_field CY;
  rand uvm_reg_field ZERO;
  rand uvm_reg_field IR;
  rand uvm_reg_field HPM3;
  rand uvm_reg_field HPM4;
  rand uvm_reg_field HPM5;
  rand uvm_reg_field reserveeeed;
  rand uvm_reg_field HPM29;
  rand uvm_reg_field HPM30;
  rand uvm_reg_field HPM31;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    CY = fld_set[0];
    ZERO = fld_set[1];
    IR = fld_set[2];
    HPM3 = fld_set[3];
    HPM4 = fld_set[4];
    HPM5 = fld_set[5];
    reserveeeed = fld_set[6];
    HPM29 = fld_set[7];
    HPM30 = fld_set[8];
    HPM31 = fld_set[9];
  endfunction

  function new(input string name="T_mcountinhibit_152");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mcycle
/////////////////////////////////////////////////////
class T_mcycle_149 extends cdns_uvm_reg;

  `uvm_object_utils(T_mcycle_149)
  rand uvm_reg_field mcycle;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mcycle = fld_set[0];
  endfunction

  function new(input string name="T_mcycle_149");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mepc
/////////////////////////////////////////////////////
class T_mepc_143 extends cdns_uvm_reg;

  `uvm_object_utils(T_mepc_143)
  rand uvm_reg_field mepc;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mepc = fld_set[0];
  endfunction

  function new(input string name="T_mepc_143");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhartid
/////////////////////////////////////////////////////
class T_mhartid_137 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhartid_137)
  rand uvm_reg_field HART_ID;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    HART_ID = fld_set[0];
  endfunction

  function new(input string name="T_mhartid_137");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_10
/////////////////////////////////////////////////////
class T_mhpcounter_10_190 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_10_190)
  rand uvm_reg_field mhpcounter_10;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_10 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_10_190");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_11
/////////////////////////////////////////////////////
class T_mhpcounter_11_191 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_11_191)
  rand uvm_reg_field mhpcounter_11;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_11 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_11_191");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_12
/////////////////////////////////////////////////////
class T_mhpcounter_12_192 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_12_192)
  rand uvm_reg_field mhpcounter_12;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_12 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_12_192");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_13
/////////////////////////////////////////////////////
class T_mhpcounter_13_193 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_13_193)
  rand uvm_reg_field mhpcounter_13;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_13 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_13_193");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_14
/////////////////////////////////////////////////////
class T_mhpcounter_14_194 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_14_194)
  rand uvm_reg_field mhpcounter_14;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_14 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_14_194");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_15
/////////////////////////////////////////////////////
class T_mhpcounter_15_195 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_15_195)
  rand uvm_reg_field mhpcounter_15;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_15 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_15_195");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_16
/////////////////////////////////////////////////////
class T_mhpcounter_16_196 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_16_196)
  rand uvm_reg_field mhpcounter_16;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_16 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_16_196");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_17
/////////////////////////////////////////////////////
class T_mhpcounter_17_197 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_17_197)
  rand uvm_reg_field mhpcounter_17;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_17 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_17_197");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_18
/////////////////////////////////////////////////////
class T_mhpcounter_18_198 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_18_198)
  rand uvm_reg_field mhpcounter_18;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_18 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_18_198");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_19
/////////////////////////////////////////////////////
class T_mhpcounter_19_199 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_19_199)
  rand uvm_reg_field mhpcounter_19;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_19 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_19_199");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_20
/////////////////////////////////////////////////////
class T_mhpcounter_20_200 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_20_200)
  rand uvm_reg_field mhpcounter_20;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_20 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_20_200");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_21
/////////////////////////////////////////////////////
class T_mhpcounter_21_201 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_21_201)
  rand uvm_reg_field mhpcounter_21;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_21 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_21_201");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_22
/////////////////////////////////////////////////////
class T_mhpcounter_22_202 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_22_202)
  rand uvm_reg_field mhpcounter_22;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_22 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_22_202");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_23
/////////////////////////////////////////////////////
class T_mhpcounter_23_203 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_23_203)
  rand uvm_reg_field mhpcounter_23;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_23 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_23_203");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_24
/////////////////////////////////////////////////////
class T_mhpcounter_24_204 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_24_204)
  rand uvm_reg_field mhpcounter_24;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_24 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_24_204");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_25
/////////////////////////////////////////////////////
class T_mhpcounter_25_205 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_25_205)
  rand uvm_reg_field mhpcounter_25;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_25 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_25_205");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_26
/////////////////////////////////////////////////////
class T_mhpcounter_26_206 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_26_206)
  rand uvm_reg_field mhpcounter_26;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_26 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_26_206");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_27
/////////////////////////////////////////////////////
class T_mhpcounter_27_207 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_27_207)
  rand uvm_reg_field mhpcounter_27;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_27 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_27_207");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_28
/////////////////////////////////////////////////////
class T_mhpcounter_28_208 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_28_208)
  rand uvm_reg_field mhpcounter_28;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_28 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_28_208");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_29
/////////////////////////////////////////////////////
class T_mhpcounter_29_209 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_29_209)
  rand uvm_reg_field mhpcounter_29;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_29 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_29_209");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_3
/////////////////////////////////////////////////////
class T_mhpcounter_3_183 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_3_183)
  rand uvm_reg_field mhpcounter_3;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_3 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_3_183");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_30
/////////////////////////////////////////////////////
class T_mhpcounter_30_210 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_30_210)
  rand uvm_reg_field mhpcounter_30;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_30 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_30_210");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_31
/////////////////////////////////////////////////////
class T_mhpcounter_31_211 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_31_211)
  rand uvm_reg_field mhpcounter_31;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_31 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_31_211");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_4
/////////////////////////////////////////////////////
class T_mhpcounter_4_184 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_4_184)
  rand uvm_reg_field mhpcounter_4;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_4 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_4_184");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_5
/////////////////////////////////////////////////////
class T_mhpcounter_5_185 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_5_185)
  rand uvm_reg_field mhpcounter_5;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_5 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_5_185");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_6
/////////////////////////////////////////////////////
class T_mhpcounter_6_186 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_6_186)
  rand uvm_reg_field mhpcounter_6;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_6 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_6_186");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_7
/////////////////////////////////////////////////////
class T_mhpcounter_7_187 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_7_187)
  rand uvm_reg_field mhpcounter_7;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_7 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_7_187");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_8
/////////////////////////////////////////////////////
class T_mhpcounter_8_188 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_8_188)
  rand uvm_reg_field mhpcounter_8;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_8 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_8_188");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpcounter_9
/////////////////////////////////////////////////////
class T_mhpcounter_9_189 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpcounter_9_189)
  rand uvm_reg_field mhpcounter_9;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpcounter_9 = fld_set[0];
  endfunction

  function new(input string name="T_mhpcounter_9_189");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_10
/////////////////////////////////////////////////////
class T_mhpevent_10_161 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_10_161)
  rand uvm_reg_field mhpevent_10;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_10 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_10_161");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_11
/////////////////////////////////////////////////////
class T_mhpevent_11_162 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_11_162)
  rand uvm_reg_field mhpevent_11;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_11 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_11_162");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_12
/////////////////////////////////////////////////////
class T_mhpevent_12_163 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_12_163)
  rand uvm_reg_field mhpevent_12;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_12 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_12_163");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_13
/////////////////////////////////////////////////////
class T_mhpevent_13_164 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_13_164)
  rand uvm_reg_field mhpevent_13;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_13 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_13_164");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_14
/////////////////////////////////////////////////////
class T_mhpevent_14_165 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_14_165)
  rand uvm_reg_field mhpevent_14;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_14 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_14_165");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_15
/////////////////////////////////////////////////////
class T_mhpevent_15_166 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_15_166)
  rand uvm_reg_field mhpevent_15;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_15 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_15_166");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_16
/////////////////////////////////////////////////////
class T_mhpevent_16_167 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_16_167)
  rand uvm_reg_field mhpevent_16;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_16 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_16_167");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_17
/////////////////////////////////////////////////////
class T_mhpevent_17_168 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_17_168)
  rand uvm_reg_field mhpevent_17;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_17 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_17_168");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_18
/////////////////////////////////////////////////////
class T_mhpevent_18_169 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_18_169)
  rand uvm_reg_field mhpevent_18;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_18 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_18_169");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_19
/////////////////////////////////////////////////////
class T_mhpevent_19_170 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_19_170)
  rand uvm_reg_field mhpevent_19;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_19 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_19_170");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_20
/////////////////////////////////////////////////////
class T_mhpevent_20_171 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_20_171)
  rand uvm_reg_field mhpevent_20;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_20 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_20_171");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_21
/////////////////////////////////////////////////////
class T_mhpevent_21_172 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_21_172)
  rand uvm_reg_field mhpevent_21;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_21 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_21_172");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_22
/////////////////////////////////////////////////////
class T_mhpevent_22_173 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_22_173)
  rand uvm_reg_field mhpevent_22;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_22 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_22_173");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_23
/////////////////////////////////////////////////////
class T_mhpevent_23_174 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_23_174)
  rand uvm_reg_field mhpevent_23;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_23 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_23_174");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_24
/////////////////////////////////////////////////////
class T_mhpevent_24_175 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_24_175)
  rand uvm_reg_field mhpevent_24;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_24 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_24_175");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_25
/////////////////////////////////////////////////////
class T_mhpevent_25_176 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_25_176)
  rand uvm_reg_field mhpevent_25;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_25 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_25_176");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_26
/////////////////////////////////////////////////////
class T_mhpevent_26_177 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_26_177)
  rand uvm_reg_field mhpevent_26;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_26 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_26_177");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_27
/////////////////////////////////////////////////////
class T_mhpevent_27_178 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_27_178)
  rand uvm_reg_field mhpevent_27;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_27 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_27_178");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_28
/////////////////////////////////////////////////////
class T_mhpevent_28_179 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_28_179)
  rand uvm_reg_field mhpevent_28;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_28 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_28_179");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_29
/////////////////////////////////////////////////////
class T_mhpevent_29_180 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_29_180)
  rand uvm_reg_field mhpevent_29;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_29 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_29_180");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_3
/////////////////////////////////////////////////////
class T_mhpevent_3_154 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_3_154)
  rand uvm_reg_field mhpevent_3;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_3 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_3_154");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_30
/////////////////////////////////////////////////////
class T_mhpevent_30_181 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_30_181)
  rand uvm_reg_field mhpevent_30;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_30 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_30_181");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_31
/////////////////////////////////////////////////////
class T_mhpevent_31_182 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_31_182)
  rand uvm_reg_field mhpevent_31;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_31 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_31_182");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_4
/////////////////////////////////////////////////////
class T_mhpevent_4_155 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_4_155)
  rand uvm_reg_field mhpevent_4;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_4 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_4_155");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_5
/////////////////////////////////////////////////////
class T_mhpevent_5_156 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_5_156)
  rand uvm_reg_field mhpevent_5;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_5 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_5_156");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_6
/////////////////////////////////////////////////////
class T_mhpevent_6_157 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_6_157)
  rand uvm_reg_field mhpevent_6;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_6 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_6_157");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_7
/////////////////////////////////////////////////////
class T_mhpevent_7_158 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_7_158)
  rand uvm_reg_field mhpevent_7;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_7 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_7_158");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_8
/////////////////////////////////////////////////////
class T_mhpevent_8_159 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_8_159)
  rand uvm_reg_field mhpevent_8;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_8 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_8_159");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mhpevent_9
/////////////////////////////////////////////////////
class T_mhpevent_9_160 extends cdns_uvm_reg;

  `uvm_object_utils(T_mhpevent_9_160)
  rand uvm_reg_field mhpevent_9;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    mhpevent_9 = fld_set[0];
  endfunction

  function new(input string name="T_mhpevent_9_160");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mie
/////////////////////////////////////////////////////
class T_mie_142 extends cdns_uvm_reg;

  `uvm_object_utils(T_mie_142)
  rand uvm_reg_field USIE;
  rand uvm_reg_field SSIE;
  rand uvm_reg_field WPRI6;
  rand uvm_reg_field MSIE;
  rand uvm_reg_field UTIE;
  rand uvm_reg_field STIE;
  rand uvm_reg_field WPRI7;
  rand uvm_reg_field MTIE;
  rand uvm_reg_field UEIE;
  rand uvm_reg_field SEIE;
  rand uvm_reg_field WPRI8;
  rand uvm_reg_field MEIE;
  rand uvm_reg_field WPRI9;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    USIE = fld_set[0];
    SSIE = fld_set[1];
    WPRI6 = fld_set[2];
    MSIE = fld_set[3];
    UTIE = fld_set[4];
    STIE = fld_set[5];
    WPRI7 = fld_set[6];
    MTIE = fld_set[7];
    UEIE = fld_set[8];
    SEIE = fld_set[9];
    WPRI8 = fld_set[10];
    MEIE = fld_set[11];
    WPRI9 = fld_set[12];
  endfunction

  function new(input string name="T_mie_142");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mimpid
/////////////////////////////////////////////////////
class T_mimpid_136 extends cdns_uvm_reg;

  `uvm_object_utils(T_mimpid_136)
  rand uvm_reg_field IMPLEMENTATION;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    IMPLEMENTATION = fld_set[0];
  endfunction

  function new(input string name="T_mimpid_136");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                minstatus
/////////////////////////////////////////////////////
class T_minstatus_151 extends cdns_uvm_reg;

  `uvm_object_utils(T_minstatus_151)
  rand uvm_reg_field int_active_lvl_prio;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    int_active_lvl_prio = fld_set[0];
  endfunction

  function new(input string name="T_minstatus_151");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                minstret
/////////////////////////////////////////////////////
class T_minstret_150 extends cdns_uvm_reg;

  `uvm_object_utils(T_minstret_150)
  rand uvm_reg_field minstret;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    minstret = fld_set[0];
  endfunction

  function new(input string name="T_minstret_150");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mip
/////////////////////////////////////////////////////
class T_mip_141 extends cdns_uvm_reg;

  `uvm_object_utils(T_mip_141)
  rand uvm_reg_field USIP;
  rand uvm_reg_field SSIP;
  rand uvm_reg_field WPRI;
  rand uvm_reg_field MSIP;
  rand uvm_reg_field UTIP;
  rand uvm_reg_field STIP;
  rand uvm_reg_field WPRI3;
  rand uvm_reg_field MTIP;
  rand uvm_reg_field UEIP;
  rand uvm_reg_field SEIP;
  rand uvm_reg_field WPRI4;
  rand uvm_reg_field MEIP;
  rand uvm_reg_field WPRI5;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    USIP = fld_set[0];
    SSIP = fld_set[1];
    WPRI = fld_set[2];
    MSIP = fld_set[3];
    UTIP = fld_set[4];
    STIP = fld_set[5];
    WPRI3 = fld_set[6];
    MTIP = fld_set[7];
    UEIP = fld_set[8];
    SEIP = fld_set[9];
    WPRI4 = fld_set[10];
    MEIP = fld_set[11];
    WPRI5 = fld_set[12];
  endfunction

  function new(input string name="T_mip_141");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mscratch
/////////////////////////////////////////////////////
class T_mscratch_139 extends cdns_uvm_reg;

  `uvm_object_utils(T_mscratch_139)
  rand uvm_reg_field MSCRATCH;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    MSCRATCH = fld_set[0];
  endfunction

  function new(input string name="T_mscratch_139");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mstatus
/////////////////////////////////////////////////////
class T_mstatus_138 extends cdns_uvm_reg;

  `uvm_object_utils(T_mstatus_138)
  rand uvm_reg_field rsvd_0;
  rand uvm_reg_field MPRV;
  rand uvm_reg_field SUM;
  rand uvm_reg_field MXR;
  rand uvm_reg_field TVM;
  rand uvm_reg_field TW;
  rand uvm_reg_field TSR;
  rand uvm_reg_field WPRI;
  rand uvm_reg_field SD;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    rsvd_0 = fld_set[0];
    MPRV = fld_set[1];
    SUM = fld_set[2];
    MXR = fld_set[3];
    TVM = fld_set[4];
    TW = fld_set[5];
    TSR = fld_set[6];
    WPRI = fld_set[7];
    SD = fld_set[8];
  endfunction

  function new(input string name="T_mstatus_138");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mtval
/////////////////////////////////////////////////////
class T_mtval_140 extends cdns_uvm_reg;

  `uvm_object_utils(T_mtval_140)
  rand uvm_reg_field MTVAL;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    MTVAL = fld_set[0];
  endfunction

  function new(input string name="T_mtval_140");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mtvec
/////////////////////////////////////////////////////
class T_mtvec_144 extends cdns_uvm_reg;

  `uvm_object_utils(T_mtvec_144)
  rand uvm_reg_field MODE;
  rand uvm_reg_field BASE;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    MODE = fld_set[0];
    BASE = fld_set[1];
  endfunction

  function new(input string name="T_mtvec_144");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                mvendorid
/////////////////////////////////////////////////////
class T_mvendorid_135 extends cdns_uvm_reg;

  `uvm_object_utils(T_mvendorid_135)
  rand uvm_reg_field OFFSET;
  rand uvm_reg_field BANK;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    OFFSET = fld_set[0];
    BANK = fld_set[1];
  endfunction

  function new(input string name="T_mvendorid_135");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                uart_reset_csr
/////////////////////////////////////////////////////
class T_uart_reset_csr_147 extends cdns_uvm_reg;

  `uvm_object_utils(T_uart_reset_csr_147)
  rand uvm_reg_field uart;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    uart = fld_set[0];
  endfunction

  function new(input string name="T_uart_reset_csr_147");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                zic_base
/////////////////////////////////////////////////////
class T_zic_base_145 extends cdns_uvm_reg;

  `uvm_object_utils(T_zic_base_145)
  rand uvm_reg_field zic_base;
  

  virtual function void build();
    uvm_reg_field fld_set[$];
    uvm_reg_field_config_ta ta = get_field_config(getconfigUID());
    build_uvm_reg_fields(this, ta, fld_set);
    
    zic_base = fld_set[0];
  endfunction

  function new(input string name="T_zic_base_145");
    super.new(name, 32, UVM_NO_COVERAGE);
  endfunction

endclass


/////////////////////////////////////////////////////
//                CSR_reg_file
/////////////////////////////////////////////////////
class T_CSR_reg_file_212 extends cdns_uvm_reg_block;

  `uvm_object_utils(T_CSR_reg_file_212)
  rand T_DATA_MEM_MAX_ADDR_146 DATA_MEM_MAX_ADDR;
  rand T_MISA_133 MISA;
  rand T_marchid_134 marchid;
  rand T_mcause_153 mcause;
  rand T_mcounteren_148 mcounteren;
  rand T_mcountinhibit_152 mcountinhibit;
  rand T_mcycle_149 mcycle;
  rand T_mepc_143 mepc;
  rand T_mhartid_137 mhartid;
  rand T_mhpcounter_10_190 mhpcounter_10;
  rand T_mhpcounter_11_191 mhpcounter_11;
  rand T_mhpcounter_12_192 mhpcounter_12;
  rand T_mhpcounter_13_193 mhpcounter_13;
  rand T_mhpcounter_14_194 mhpcounter_14;
  rand T_mhpcounter_15_195 mhpcounter_15;
  rand T_mhpcounter_16_196 mhpcounter_16;
  rand T_mhpcounter_17_197 mhpcounter_17;
  rand T_mhpcounter_18_198 mhpcounter_18;
  rand T_mhpcounter_19_199 mhpcounter_19;
  rand T_mhpcounter_20_200 mhpcounter_20;
  rand T_mhpcounter_21_201 mhpcounter_21;
  rand T_mhpcounter_22_202 mhpcounter_22;
  rand T_mhpcounter_23_203 mhpcounter_23;
  rand T_mhpcounter_24_204 mhpcounter_24;
  rand T_mhpcounter_25_205 mhpcounter_25;
  rand T_mhpcounter_26_206 mhpcounter_26;
  rand T_mhpcounter_27_207 mhpcounter_27;
  rand T_mhpcounter_28_208 mhpcounter_28;
  rand T_mhpcounter_29_209 mhpcounter_29;
  rand T_mhpcounter_3_183 mhpcounter_3;
  rand T_mhpcounter_30_210 mhpcounter_30;
  rand T_mhpcounter_31_211 mhpcounter_31;
  rand T_mhpcounter_4_184 mhpcounter_4;
  rand T_mhpcounter_5_185 mhpcounter_5;
  rand T_mhpcounter_6_186 mhpcounter_6;
  rand T_mhpcounter_7_187 mhpcounter_7;
  rand T_mhpcounter_8_188 mhpcounter_8;
  rand T_mhpcounter_9_189 mhpcounter_9;
  rand T_mhpevent_10_161 mhpevent_10;
  rand T_mhpevent_11_162 mhpevent_11;
  rand T_mhpevent_12_163 mhpevent_12;
  rand T_mhpevent_13_164 mhpevent_13;
  rand T_mhpevent_14_165 mhpevent_14;
  rand T_mhpevent_15_166 mhpevent_15;
  rand T_mhpevent_16_167 mhpevent_16;
  rand T_mhpevent_17_168 mhpevent_17;
  rand T_mhpevent_18_169 mhpevent_18;
  rand T_mhpevent_19_170 mhpevent_19;
  rand T_mhpevent_20_171 mhpevent_20;
  rand T_mhpevent_21_172 mhpevent_21;
  rand T_mhpevent_22_173 mhpevent_22;
  rand T_mhpevent_23_174 mhpevent_23;
  rand T_mhpevent_24_175 mhpevent_24;
  rand T_mhpevent_25_176 mhpevent_25;
  rand T_mhpevent_26_177 mhpevent_26;
  rand T_mhpevent_27_178 mhpevent_27;
  rand T_mhpevent_28_179 mhpevent_28;
  rand T_mhpevent_29_180 mhpevent_29;
  rand T_mhpevent_3_154 mhpevent_3;
  rand T_mhpevent_30_181 mhpevent_30;
  rand T_mhpevent_31_182 mhpevent_31;
  rand T_mhpevent_4_155 mhpevent_4;
  rand T_mhpevent_5_156 mhpevent_5;
  rand T_mhpevent_6_157 mhpevent_6;
  rand T_mhpevent_7_158 mhpevent_7;
  rand T_mhpevent_8_159 mhpevent_8;
  rand T_mhpevent_9_160 mhpevent_9;
  rand T_mie_142 mie;
  rand T_mimpid_136 mimpid;
  rand T_minstatus_151 minstatus;
  rand T_minstret_150 minstret;
  rand T_mip_141 mip;
  rand T_mscratch_139 mscratch;
  rand T_mstatus_138 mstatus;
  rand T_mtval_140 mtval;
  rand T_mtvec_144 mtvec;
  rand T_mvendorid_135 mvendorid;
  rand T_uart_reset_csr_147 uart_reset_csr;
  rand T_zic_base_145 zic_base;

  virtual function void build();
    uvm_reg  reg_set[$];
    default_map = create_map(get_name(), 'h0, 4, UVM_LITTLE_ENDIAN, 1);
    begin
       uvm_reg_config_ta ta = get_reg_config("CSR_registers.CSR_reg_file");
       build_uvm_regs(default_map, this, null, ta, reg_set);
    end
    if(! $cast(DATA_MEM_MAX_ADDR, reg_set[0]))
      `uvm_error("UVM_REG", "DATA_MEM_MAX_ADDR register casting error")
    if(! $cast(MISA, reg_set[1]))
      `uvm_error("UVM_REG", "MISA register casting error")
    if(! $cast(marchid, reg_set[2]))
      `uvm_error("UVM_REG", "marchid register casting error")
    if(! $cast(mcause, reg_set[3]))
      `uvm_error("UVM_REG", "mcause register casting error")
    if(! $cast(mcounteren, reg_set[4]))
      `uvm_error("UVM_REG", "mcounteren register casting error")
    if(! $cast(mcountinhibit, reg_set[5]))
      `uvm_error("UVM_REG", "mcountinhibit register casting error")
    if(! $cast(mcycle, reg_set[6]))
      `uvm_error("UVM_REG", "mcycle register casting error")
    if(! $cast(mepc, reg_set[7]))
      `uvm_error("UVM_REG", "mepc register casting error")
    if(! $cast(mhartid, reg_set[8]))
      `uvm_error("UVM_REG", "mhartid register casting error")
    if(! $cast(mhpcounter_10, reg_set[9]))
      `uvm_error("UVM_REG", "mhpcounter_10 register casting error")
    if(! $cast(mhpcounter_11, reg_set[10]))
      `uvm_error("UVM_REG", "mhpcounter_11 register casting error")
    if(! $cast(mhpcounter_12, reg_set[11]))
      `uvm_error("UVM_REG", "mhpcounter_12 register casting error")
    if(! $cast(mhpcounter_13, reg_set[12]))
      `uvm_error("UVM_REG", "mhpcounter_13 register casting error")
    if(! $cast(mhpcounter_14, reg_set[13]))
      `uvm_error("UVM_REG", "mhpcounter_14 register casting error")
    if(! $cast(mhpcounter_15, reg_set[14]))
      `uvm_error("UVM_REG", "mhpcounter_15 register casting error")
    if(! $cast(mhpcounter_16, reg_set[15]))
      `uvm_error("UVM_REG", "mhpcounter_16 register casting error")
    if(! $cast(mhpcounter_17, reg_set[16]))
      `uvm_error("UVM_REG", "mhpcounter_17 register casting error")
    if(! $cast(mhpcounter_18, reg_set[17]))
      `uvm_error("UVM_REG", "mhpcounter_18 register casting error")
    if(! $cast(mhpcounter_19, reg_set[18]))
      `uvm_error("UVM_REG", "mhpcounter_19 register casting error")
    if(! $cast(mhpcounter_20, reg_set[19]))
      `uvm_error("UVM_REG", "mhpcounter_20 register casting error")
    if(! $cast(mhpcounter_21, reg_set[20]))
      `uvm_error("UVM_REG", "mhpcounter_21 register casting error")
    if(! $cast(mhpcounter_22, reg_set[21]))
      `uvm_error("UVM_REG", "mhpcounter_22 register casting error")
    if(! $cast(mhpcounter_23, reg_set[22]))
      `uvm_error("UVM_REG", "mhpcounter_23 register casting error")
    if(! $cast(mhpcounter_24, reg_set[23]))
      `uvm_error("UVM_REG", "mhpcounter_24 register casting error")
    if(! $cast(mhpcounter_25, reg_set[24]))
      `uvm_error("UVM_REG", "mhpcounter_25 register casting error")
    if(! $cast(mhpcounter_26, reg_set[25]))
      `uvm_error("UVM_REG", "mhpcounter_26 register casting error")
    if(! $cast(mhpcounter_27, reg_set[26]))
      `uvm_error("UVM_REG", "mhpcounter_27 register casting error")
    if(! $cast(mhpcounter_28, reg_set[27]))
      `uvm_error("UVM_REG", "mhpcounter_28 register casting error")
    if(! $cast(mhpcounter_29, reg_set[28]))
      `uvm_error("UVM_REG", "mhpcounter_29 register casting error")
    if(! $cast(mhpcounter_3, reg_set[29]))
      `uvm_error("UVM_REG", "mhpcounter_3 register casting error")
    if(! $cast(mhpcounter_30, reg_set[30]))
      `uvm_error("UVM_REG", "mhpcounter_30 register casting error")
    if(! $cast(mhpcounter_31, reg_set[31]))
      `uvm_error("UVM_REG", "mhpcounter_31 register casting error")
    if(! $cast(mhpcounter_4, reg_set[32]))
      `uvm_error("UVM_REG", "mhpcounter_4 register casting error")
    if(! $cast(mhpcounter_5, reg_set[33]))
      `uvm_error("UVM_REG", "mhpcounter_5 register casting error")
    if(! $cast(mhpcounter_6, reg_set[34]))
      `uvm_error("UVM_REG", "mhpcounter_6 register casting error")
    if(! $cast(mhpcounter_7, reg_set[35]))
      `uvm_error("UVM_REG", "mhpcounter_7 register casting error")
    if(! $cast(mhpcounter_8, reg_set[36]))
      `uvm_error("UVM_REG", "mhpcounter_8 register casting error")
    if(! $cast(mhpcounter_9, reg_set[37]))
      `uvm_error("UVM_REG", "mhpcounter_9 register casting error")
    if(! $cast(mhpevent_10, reg_set[38]))
      `uvm_error("UVM_REG", "mhpevent_10 register casting error")
    if(! $cast(mhpevent_11, reg_set[39]))
      `uvm_error("UVM_REG", "mhpevent_11 register casting error")
    if(! $cast(mhpevent_12, reg_set[40]))
      `uvm_error("UVM_REG", "mhpevent_12 register casting error")
    if(! $cast(mhpevent_13, reg_set[41]))
      `uvm_error("UVM_REG", "mhpevent_13 register casting error")
    if(! $cast(mhpevent_14, reg_set[42]))
      `uvm_error("UVM_REG", "mhpevent_14 register casting error")
    if(! $cast(mhpevent_15, reg_set[43]))
      `uvm_error("UVM_REG", "mhpevent_15 register casting error")
    if(! $cast(mhpevent_16, reg_set[44]))
      `uvm_error("UVM_REG", "mhpevent_16 register casting error")
    if(! $cast(mhpevent_17, reg_set[45]))
      `uvm_error("UVM_REG", "mhpevent_17 register casting error")
    if(! $cast(mhpevent_18, reg_set[46]))
      `uvm_error("UVM_REG", "mhpevent_18 register casting error")
    if(! $cast(mhpevent_19, reg_set[47]))
      `uvm_error("UVM_REG", "mhpevent_19 register casting error")
    if(! $cast(mhpevent_20, reg_set[48]))
      `uvm_error("UVM_REG", "mhpevent_20 register casting error")
    if(! $cast(mhpevent_21, reg_set[49]))
      `uvm_error("UVM_REG", "mhpevent_21 register casting error")
    if(! $cast(mhpevent_22, reg_set[50]))
      `uvm_error("UVM_REG", "mhpevent_22 register casting error")
    if(! $cast(mhpevent_23, reg_set[51]))
      `uvm_error("UVM_REG", "mhpevent_23 register casting error")
    if(! $cast(mhpevent_24, reg_set[52]))
      `uvm_error("UVM_REG", "mhpevent_24 register casting error")
    if(! $cast(mhpevent_25, reg_set[53]))
      `uvm_error("UVM_REG", "mhpevent_25 register casting error")
    if(! $cast(mhpevent_26, reg_set[54]))
      `uvm_error("UVM_REG", "mhpevent_26 register casting error")
    if(! $cast(mhpevent_27, reg_set[55]))
      `uvm_error("UVM_REG", "mhpevent_27 register casting error")
    if(! $cast(mhpevent_28, reg_set[56]))
      `uvm_error("UVM_REG", "mhpevent_28 register casting error")
    if(! $cast(mhpevent_29, reg_set[57]))
      `uvm_error("UVM_REG", "mhpevent_29 register casting error")
    if(! $cast(mhpevent_3, reg_set[58]))
      `uvm_error("UVM_REG", "mhpevent_3 register casting error")
    if(! $cast(mhpevent_30, reg_set[59]))
      `uvm_error("UVM_REG", "mhpevent_30 register casting error")
    if(! $cast(mhpevent_31, reg_set[60]))
      `uvm_error("UVM_REG", "mhpevent_31 register casting error")
    if(! $cast(mhpevent_4, reg_set[61]))
      `uvm_error("UVM_REG", "mhpevent_4 register casting error")
    if(! $cast(mhpevent_5, reg_set[62]))
      `uvm_error("UVM_REG", "mhpevent_5 register casting error")
    if(! $cast(mhpevent_6, reg_set[63]))
      `uvm_error("UVM_REG", "mhpevent_6 register casting error")
    if(! $cast(mhpevent_7, reg_set[64]))
      `uvm_error("UVM_REG", "mhpevent_7 register casting error")
    if(! $cast(mhpevent_8, reg_set[65]))
      `uvm_error("UVM_REG", "mhpevent_8 register casting error")
    if(! $cast(mhpevent_9, reg_set[66]))
      `uvm_error("UVM_REG", "mhpevent_9 register casting error")
    if(! $cast(mie, reg_set[67]))
      `uvm_error("UVM_REG", "mie register casting error")
    if(! $cast(mimpid, reg_set[68]))
      `uvm_error("UVM_REG", "mimpid register casting error")
    if(! $cast(minstatus, reg_set[69]))
      `uvm_error("UVM_REG", "minstatus register casting error")
    if(! $cast(minstret, reg_set[70]))
      `uvm_error("UVM_REG", "minstret register casting error")
    if(! $cast(mip, reg_set[71]))
      `uvm_error("UVM_REG", "mip register casting error")
    if(! $cast(mscratch, reg_set[72]))
      `uvm_error("UVM_REG", "mscratch register casting error")
    if(! $cast(mstatus, reg_set[73]))
      `uvm_error("UVM_REG", "mstatus register casting error")
    if(! $cast(mtval, reg_set[74]))
      `uvm_error("UVM_REG", "mtval register casting error")
    if(! $cast(mtvec, reg_set[75]))
      `uvm_error("UVM_REG", "mtvec register casting error")
    if(! $cast(mvendorid, reg_set[76]))
      `uvm_error("UVM_REG", "mvendorid register casting error")
    if(! $cast(uart_reset_csr, reg_set[77]))
      `uvm_error("UVM_REG", "uart_reset_csr register casting error")
    if(! $cast(zic_base, reg_set[78]))
      `uvm_error("UVM_REG", "zic_base register casting error")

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
  rand T_CSR_reg_file_212 CSR_reg_file;

  virtual function void build();
    register_block = create_map("register_block", 'h0, 4, UVM_LITTLE_ENDIAN, 1);
    default_map = register_block;
    CSR_reg_file = T_CSR_reg_file_212::type_id::create("CSR_reg_file", , get_full_name());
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
         "T_DATA_MEM_MAX_ADDR_146": begin T_DATA_MEM_MAX_ADDR_146 DATA_MEM_MAX_ADDR = new(objectname); create = DATA_MEM_MAX_ADDR;  end
         "T_MISA_133": begin T_MISA_133 MISA = new(objectname); create = MISA;  end
         "T_marchid_134": begin T_marchid_134 marchid = new(objectname); create = marchid;  end
         "T_mcause_153": begin T_mcause_153 mcause = new(objectname); create = mcause;  end
         "T_mcounteren_148": begin T_mcounteren_148 mcounteren = new(objectname); create = mcounteren;  end
         "T_mcountinhibit_152": begin T_mcountinhibit_152 mcountinhibit = new(objectname); create = mcountinhibit;  end
         "T_mcycle_149": begin T_mcycle_149 mcycle = new(objectname); create = mcycle;  end
         "T_mepc_143": begin T_mepc_143 mepc = new(objectname); create = mepc;  end
         "T_mhartid_137": begin T_mhartid_137 mhartid = new(objectname); create = mhartid;  end
         "T_mhpcounter_10_190": begin T_mhpcounter_10_190 mhpcounter_10 = new(objectname); create = mhpcounter_10;  end
         "T_mhpcounter_11_191": begin T_mhpcounter_11_191 mhpcounter_11 = new(objectname); create = mhpcounter_11;  end
         "T_mhpcounter_12_192": begin T_mhpcounter_12_192 mhpcounter_12 = new(objectname); create = mhpcounter_12;  end
         "T_mhpcounter_13_193": begin T_mhpcounter_13_193 mhpcounter_13 = new(objectname); create = mhpcounter_13;  end
         "T_mhpcounter_14_194": begin T_mhpcounter_14_194 mhpcounter_14 = new(objectname); create = mhpcounter_14;  end
         "T_mhpcounter_15_195": begin T_mhpcounter_15_195 mhpcounter_15 = new(objectname); create = mhpcounter_15;  end
         "T_mhpcounter_16_196": begin T_mhpcounter_16_196 mhpcounter_16 = new(objectname); create = mhpcounter_16;  end
         "T_mhpcounter_17_197": begin T_mhpcounter_17_197 mhpcounter_17 = new(objectname); create = mhpcounter_17;  end
         "T_mhpcounter_18_198": begin T_mhpcounter_18_198 mhpcounter_18 = new(objectname); create = mhpcounter_18;  end
         "T_mhpcounter_19_199": begin T_mhpcounter_19_199 mhpcounter_19 = new(objectname); create = mhpcounter_19;  end
         "T_mhpcounter_20_200": begin T_mhpcounter_20_200 mhpcounter_20 = new(objectname); create = mhpcounter_20;  end
         "T_mhpcounter_21_201": begin T_mhpcounter_21_201 mhpcounter_21 = new(objectname); create = mhpcounter_21;  end
         "T_mhpcounter_22_202": begin T_mhpcounter_22_202 mhpcounter_22 = new(objectname); create = mhpcounter_22;  end
         "T_mhpcounter_23_203": begin T_mhpcounter_23_203 mhpcounter_23 = new(objectname); create = mhpcounter_23;  end
         "T_mhpcounter_24_204": begin T_mhpcounter_24_204 mhpcounter_24 = new(objectname); create = mhpcounter_24;  end
         "T_mhpcounter_25_205": begin T_mhpcounter_25_205 mhpcounter_25 = new(objectname); create = mhpcounter_25;  end
         "T_mhpcounter_26_206": begin T_mhpcounter_26_206 mhpcounter_26 = new(objectname); create = mhpcounter_26;  end
         "T_mhpcounter_27_207": begin T_mhpcounter_27_207 mhpcounter_27 = new(objectname); create = mhpcounter_27;  end
         "T_mhpcounter_28_208": begin T_mhpcounter_28_208 mhpcounter_28 = new(objectname); create = mhpcounter_28;  end
         "T_mhpcounter_29_209": begin T_mhpcounter_29_209 mhpcounter_29 = new(objectname); create = mhpcounter_29;  end
         "T_mhpcounter_3_183": begin T_mhpcounter_3_183 mhpcounter_3 = new(objectname); create = mhpcounter_3;  end
         "T_mhpcounter_30_210": begin T_mhpcounter_30_210 mhpcounter_30 = new(objectname); create = mhpcounter_30;  end
         "T_mhpcounter_31_211": begin T_mhpcounter_31_211 mhpcounter_31 = new(objectname); create = mhpcounter_31;  end
         "T_mhpcounter_4_184": begin T_mhpcounter_4_184 mhpcounter_4 = new(objectname); create = mhpcounter_4;  end
         "T_mhpcounter_5_185": begin T_mhpcounter_5_185 mhpcounter_5 = new(objectname); create = mhpcounter_5;  end
         "T_mhpcounter_6_186": begin T_mhpcounter_6_186 mhpcounter_6 = new(objectname); create = mhpcounter_6;  end
         "T_mhpcounter_7_187": begin T_mhpcounter_7_187 mhpcounter_7 = new(objectname); create = mhpcounter_7;  end
         "T_mhpcounter_8_188": begin T_mhpcounter_8_188 mhpcounter_8 = new(objectname); create = mhpcounter_8;  end
         "T_mhpcounter_9_189": begin T_mhpcounter_9_189 mhpcounter_9 = new(objectname); create = mhpcounter_9;  end
         "T_mhpevent_10_161": begin T_mhpevent_10_161 mhpevent_10 = new(objectname); create = mhpevent_10;  end
         "T_mhpevent_11_162": begin T_mhpevent_11_162 mhpevent_11 = new(objectname); create = mhpevent_11;  end
         "T_mhpevent_12_163": begin T_mhpevent_12_163 mhpevent_12 = new(objectname); create = mhpevent_12;  end
         "T_mhpevent_13_164": begin T_mhpevent_13_164 mhpevent_13 = new(objectname); create = mhpevent_13;  end
         "T_mhpevent_14_165": begin T_mhpevent_14_165 mhpevent_14 = new(objectname); create = mhpevent_14;  end
         "T_mhpevent_15_166": begin T_mhpevent_15_166 mhpevent_15 = new(objectname); create = mhpevent_15;  end
         "T_mhpevent_16_167": begin T_mhpevent_16_167 mhpevent_16 = new(objectname); create = mhpevent_16;  end
         "T_mhpevent_17_168": begin T_mhpevent_17_168 mhpevent_17 = new(objectname); create = mhpevent_17;  end
         "T_mhpevent_18_169": begin T_mhpevent_18_169 mhpevent_18 = new(objectname); create = mhpevent_18;  end
         "T_mhpevent_19_170": begin T_mhpevent_19_170 mhpevent_19 = new(objectname); create = mhpevent_19;  end
         "T_mhpevent_20_171": begin T_mhpevent_20_171 mhpevent_20 = new(objectname); create = mhpevent_20;  end
         "T_mhpevent_21_172": begin T_mhpevent_21_172 mhpevent_21 = new(objectname); create = mhpevent_21;  end
         "T_mhpevent_22_173": begin T_mhpevent_22_173 mhpevent_22 = new(objectname); create = mhpevent_22;  end
         "T_mhpevent_23_174": begin T_mhpevent_23_174 mhpevent_23 = new(objectname); create = mhpevent_23;  end
         "T_mhpevent_24_175": begin T_mhpevent_24_175 mhpevent_24 = new(objectname); create = mhpevent_24;  end
         "T_mhpevent_25_176": begin T_mhpevent_25_176 mhpevent_25 = new(objectname); create = mhpevent_25;  end
         "T_mhpevent_26_177": begin T_mhpevent_26_177 mhpevent_26 = new(objectname); create = mhpevent_26;  end
         "T_mhpevent_27_178": begin T_mhpevent_27_178 mhpevent_27 = new(objectname); create = mhpevent_27;  end
         "T_mhpevent_28_179": begin T_mhpevent_28_179 mhpevent_28 = new(objectname); create = mhpevent_28;  end
         "T_mhpevent_29_180": begin T_mhpevent_29_180 mhpevent_29 = new(objectname); create = mhpevent_29;  end
         "T_mhpevent_3_154": begin T_mhpevent_3_154 mhpevent_3 = new(objectname); create = mhpevent_3;  end
         "T_mhpevent_30_181": begin T_mhpevent_30_181 mhpevent_30 = new(objectname); create = mhpevent_30;  end
         "T_mhpevent_31_182": begin T_mhpevent_31_182 mhpevent_31 = new(objectname); create = mhpevent_31;  end
         "T_mhpevent_4_155": begin T_mhpevent_4_155 mhpevent_4 = new(objectname); create = mhpevent_4;  end
         "T_mhpevent_5_156": begin T_mhpevent_5_156 mhpevent_5 = new(objectname); create = mhpevent_5;  end
         "T_mhpevent_6_157": begin T_mhpevent_6_157 mhpevent_6 = new(objectname); create = mhpevent_6;  end
         "T_mhpevent_7_158": begin T_mhpevent_7_158 mhpevent_7 = new(objectname); create = mhpevent_7;  end
         "T_mhpevent_8_159": begin T_mhpevent_8_159 mhpevent_8 = new(objectname); create = mhpevent_8;  end
         "T_mhpevent_9_160": begin T_mhpevent_9_160 mhpevent_9 = new(objectname); create = mhpevent_9;  end
         "T_mie_142": begin T_mie_142 mie = new(objectname); create = mie;  end
         "T_mimpid_136": begin T_mimpid_136 mimpid = new(objectname); create = mimpid;  end
         "T_minstatus_151": begin T_minstatus_151 minstatus = new(objectname); create = minstatus;  end
         "T_minstret_150": begin T_minstret_150 minstret = new(objectname); create = minstret;  end
         "T_mip_141": begin T_mip_141 mip = new(objectname); create = mip;  end
         "T_mscratch_139": begin T_mscratch_139 mscratch = new(objectname); create = mscratch;  end
         "T_mstatus_138": begin T_mstatus_138 mstatus = new(objectname); create = mstatus;  end
         "T_mtval_140": begin T_mtval_140 mtval = new(objectname); create = mtval;  end
         "T_mtvec_144": begin T_mtvec_144 mtvec = new(objectname); create = mtvec;  end
         "T_mvendorid_135": begin T_mvendorid_135 mvendorid = new(objectname); create = mvendorid;  end
         "T_uart_reset_csr_147": begin T_uart_reset_csr_147 uart_reset_csr = new(objectname); create = uart_reset_csr;  end
         "T_zic_base_145": begin T_zic_base_145 zic_base = new(objectname); create = zic_base;  end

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



