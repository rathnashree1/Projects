class mailbox_env extends uvm_env;

  `uvm_component_utils(mailbox_env)

  print_mailbox p_mbx;
  multiplication mul_mbx;
  division  div_mbx;
  addition  add_mbx;
  armstrong_number arm_mbx;
  palindrome pal_mbx;
  custom    cust_mbx;
  subtraction sub_mbx;
  and_op and_op_mbx;
  or_op or_op_mbx;
  xor_op xor_op_mbx; 
  rem_op rem_op_mbx;
  search search_mbx;
  branch_jump branch_jump_mbx;
  shift_op shift_op_mbx;
  srl_op srl_op_mbx;
  sra_op sra_op_mbx;
  slt_op slt_op_mbx;
  sanity_irq sanity_irq_mbx;
  irq_comprehensive irq_mbx;
  irq_exceptions irq_exceptions_mbx;
  irq_remap irq_remap_mbx;
  irq_asynchronous irq_asynchronous_mbx;
  load_store_1 load_store_1_mbx ;
  load_store_2 load_store_2_mbx;
  load_store_3 load_store_3_mbx;
  lui lui_mbx;
  prime_no prime_no_mbx;
  cordic cordic_mbx;
  fibinocci fibinocci_mbx;
  aes aes_mbx;
  coremark coremark_mbx;
  dhrystone dhrystone_mbx;
  cpi cpi_mbx;
  csr csr_mbx;
  zicmem zicmem_mbx;
  sanity_isa_1 sanity_isa_1_mbx;
  sanity_isa_2 sanity_isa_2_mbx;
  asm_irq asm_irq_mbx;
  auipc auipc_mbx;
  jal_jalr jal_jalr_mbx;
  debug_test debug_test_mbx ;
  fir_filter fir_filter_mbx ;
  //wdt wdt_mbx;
  average average_mbx;
  catalan_no cat_mbx;
  dm_resume_test dm_mbx;
  cube cube_mbx;
  cuberoot cuberoot_mbx;
  gcd gcd_mbx;
  hcf hcf_mbx;
  inverse_modulo inverse_mbx;
  linker_symbols linker_mbx;
  multiple_access multiple_mbx;
  sha sha_mbx;
  crc crc_mbx;
  multiplication64 multiplication64_mbx;
  squareroot squareroot_mbx;
  factorial factorial_mbx; 
  modulo_arthematic modulo_arthematic_mbx;
  percentage percentage_mbx;
  lcm lcm_mbx;
  modulo_exponentiation modulo_exponentiation_mbx;

  memory_map memory_mbx;
  c_pointer_task c_pointer_task_mbx;

  hello_zprintf h_zprintf;          // Zprintf testing on 21/08/2023

  zicmem_tuto zicmem_tut;           // ZIC testing on 4/09/2023

 reg_rd_wr reg_rd_wr_mbx;

  extern function new(string name="mailbox_env",uvm_component parent=null);
  extern function void build_phase(uvm_phase phase);

endclass : mailbox_env

function mailbox_env::new(string name="mailbox_env",uvm_component parent=null);
  super.new(name,parent);
endfunction : new

function void mailbox_env::build_phase(uvm_phase phase);
  super.build_phase(phase);	
  if($test$plusargs("print_mailbox"))
    p_mbx = print_mailbox::type_id::create("p_mbx",this);
  if($test$plusargs("multiplication"))
    mul_mbx = multiplication::type_id::create("mul_mbx",this);
  if($test$plusargs("addition"))
    add_mbx = addition::type_id::create("add_mbx",this);
  if($test$plusargs("armstrong_number"))
    arm_mbx = armstrong_number::type_id::create("arm_mbx",this);
  if($test$plusargs("subtraction"))
    sub_mbx = subtraction::type_id::create("sub_mbx",this);
 if($test$plusargs("custom"))
    cust_mbx = custom::type_id::create("cust_mbx",this);
  if($test$plusargs("division"))
    div_mbx = division::type_id::create("div_mbx",this);
  if($test$plusargs("and_op"))
    and_op_mbx = and_op::type_id::create("and_op_mbx",this);
 if($test$plusargs("xor_op"))
    xor_op_mbx = xor_op::type_id::create("xor_op_mbx",this);
  if($test$plusargs("or_op"))
    or_op_mbx = or_op::type_id::create("or_op_mbx",this);
if($test$plusargs("rem_op"))
    rem_op_mbx = rem_op::type_id::create("rem_op_mbx",this);
if($test$plusargs("search"))
    search_mbx = search::type_id::create("search_mbx",this);
if($test$plusargs("branch_jump"))
    branch_jump_mbx = branch_jump::type_id::create("branch_jump_mbx",this);
if($test$plusargs("shift_op"))
    shift_op_mbx = shift_op::type_id::create("shift_op_mbx",this);
if($test$plusargs("srl_op"))
    srl_op_mbx = srl_op::type_id::create("srl_op_mbx",this);
if($test$plusargs("sra_op"))
    sra_op_mbx = sra_op::type_id::create("sra_op_mbx",this);
if($test$plusargs("slt_op"))
    slt_op_mbx = slt_op::type_id::create("slt_op_mbx",this);
if($test$plusargs("load_store_1"))
    load_store_1_mbx = load_store_1::type_id::create("load_store_1_mbx",this);
if($test$plusargs("load_store_2"))
    load_store_2_mbx = load_store_2::type_id::create("load_store_2_mbx",this);
if($test$plusargs("load_store_3"))
    load_store_3_mbx = load_store_3::type_id::create("load_store_3_mbx",this);
if($test$plusargs("lui"))
    lui_mbx = lui::type_id::create("lui_mbx",this);
if($test$plusargs("sanity_irq"))
    sanity_irq_mbx = sanity_irq::type_id::create("sanity_irq_mbx",this);
if($test$plusargs("asm_irq"))
    asm_irq_mbx = asm_irq::type_id::create("asm_irq_mbx",this);
if($test$plusargs("sanity_isa_1"))
    sanity_isa_1_mbx = sanity_isa_1::type_id::create("sanity_isa_1_mbx",this);
if($test$plusargs("sanity_isa_2"))
    sanity_isa_2_mbx = sanity_isa_2::type_id::create("sanity_isa_2_mbx",this);
if($test$plusargs("palindrome"))
    pal_mbx = palindrome::type_id::create("pal_mbx",this);
if($test$plusargs("irq_comprehensive"))
    irq_mbx = irq_comprehensive ::type_id::create("irq_mbx",this);
if($test$plusargs("irq_remap"))
    irq_remap_mbx = irq_remap ::type_id::create("irq_remap_mbx",this);
if($test$plusargs("irq_asynchronous"))
    irq_asynchronous_mbx = irq_asynchronous ::type_id::create("irq_asynchronous_mbx",this);
if($test$plusargs("irq_exceptions"))
    irq_exceptions_mbx = irq_exceptions::type_id::create("irq_exceptions_mbx",this);
if($test$plusargs("prime_no"))
    prime_no_mbx = prime_no::type_id::create("prime_no_mbx",this);
if($test$plusargs("cordic"))
    cordic_mbx = cordic::type_id::create("cordic_mbx",this);
if($test$plusargs("fibinocci"))
    fibinocci_mbx = fibinocci::type_id::create("fibinocci_mbx",this);
if($test$plusargs("aes"))
    aes_mbx = aes::type_id::create("aes_mbx",this);
if($test$plusargs("coremark"))
    coremark_mbx = coremark::type_id::create("coremark_mbx",this);
if($test$plusargs("dhrystone"))
    dhrystone_mbx = dhrystone::type_id::create("dhrystone_mbx",this);
 if($test$plusargs("cpi"))
    cpi_mbx = cpi::type_id::create("cpi_mbx",this);
if($test$plusargs("csr"))
    csr_mbx = csr::type_id::create("csr_mbx",this);

if($test$plusargs("zicmem"))
    zicmem_mbx = zicmem::type_id::create("zicmem_mbx",this);
if($test$plusargs("factorial"))
    factorial_mbx = factorial::type_id::create("factorial_mbx",this);    
if($test$plusargs("auipc"))
    auipc_mbx = auipc::type_id::create("auipc_mbx",this);
if($test$plusargs("jal_jalr"))
    jal_jalr_mbx = jal_jalr::type_id::create("jal_jalr_mbx",this);
if($test$plusargs("debug_test"))
    debug_test_mbx = debug_test::type_id::create("debug_test_mbx",this);
if($test$plusargs("fir_filter"))
    fir_filter_mbx = fir_filter::type_id::create("fir_filter_mbx",this);
//if($test$plusargs("wdt"))
  //  wdt_mbx = wdt::type_id::create("wdt_mbx",this);
if($test$plusargs("average"))
    average_mbx = average::type_id::create("average_mbx",this);
if($test$plusargs("catalan_no"))
    cat_mbx = catalan_no::type_id::create("cat_mbx",this);
if($test$plusargs("dm_resume_test"))
    dm_mbx = dm_resume_test::type_id::create("dm_mbx",this);
if($test$plusargs("cube"))
    cube_mbx = cube::type_id::create("cube_mbx",this);
if($test$plusargs("cuberoot"))
    cuberoot_mbx = cuberoot::type_id::create("cuberoot_mbx",this);
if($test$plusargs("gcd"))
    gcd_mbx = gcd::type_id::create("gcd_mbx",this);
if($test$plusargs("hcf"))
    hcf_mbx = hcf::type_id::create("hcf_mbx",this);
if($test$plusargs("inverse_modulo"))
    inverse_mbx = inverse_modulo::type_id::create("inverse_mbx",this);
if($test$plusargs("linker_symbols"))
    linker_mbx = linker_symbols::type_id::create("linker_mbx",this);
if($test$plusargs("multiple_access"))
    multiple_mbx = multiple_access::type_id::create("multiple_mbx",this);
if($test$plusargs("sha"))
    sha_mbx = sha::type_id::create("sha_mbx",this);
if($test$plusargs("crc"))
    crc_mbx = crc::type_id::create("crc_mbx",this);
if($test$plusargs("multiplication64"))
    multiplication64_mbx = multiplication64::type_id::create("multiplication64_mbx",this);
if($test$plusargs("modulo_arthematic"))
    modulo_arthematic_mbx = modulo_arthematic::type_id::create("modulo_arthematic_mbx",this);
if($test$plusargs("lcm"))
    lcm_mbx = lcm::type_id::create("lcm_mbx",this);
if($test$plusargs("modulo_exponentiation"))
    modulo_exponentiation_mbx = modulo_exponentiation::type_id::create("modulo_exponentiation_mbx",this);
if($test$plusargs("squareroot"))
    squareroot_mbx = squareroot::type_id::create("squareroot_mbx",this);

if($test$plusargs("percentage"))
    percentage_mbx = percentage::type_id::create("percentage_mbx",this);

  if($test$plusargs("reg_rd_wr"))
    reg_rd_wr_mbx = reg_rd_wr::type_id::create("reg_rd_wr_mbx",this);


 if($test$plusargs("hello_zprintf"))
    h_zprintf = hello_zprintf::type_id::create("h_zprintf",this);

if($test$plusargs("zicmem_tuto"))
    zicmem_tut = zicmem_tuto::type_id::create("zicmem_tut",this);

if($test$plusargs("memory_map"))
    memory_mbx = memory_map::type_id::create("memory_mbx",this);
if($test$plusargs("c_pointer_task"))
    c_pointer_task_mbx = c_pointer_task::type_id::create("c_pointer_task_mbx",this);
endfunction : build_phase
 
