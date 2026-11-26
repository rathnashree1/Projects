 class test extends uvm_test;
  
  `ifdef OLD_VERSION_CODE_SUPPORT
    APB_SUBSYTEM_regs_t model;
	`else
    APB_SUBSYTEM_regs_vendor_spiritconsortium_org_library_uvm_reg_ex_version_1_4 model; 
	`endif
    uvc_pkg::uvc_env#(virtual uvc_intf) uenv;
    reg2uvc_adapter reg2uvc;
    uvm_reg_predictor#(uvc_pkg::transaction) predictor;
  
    virtual function void build_phase(uvm_phase phase);
      bit init_recording;
      super.build_phase(phase);
      // Enable transfer recording for everything
      if(!$value$plusargs("UVM_RECORDING=%b", init_recording)) init_recording = 0;
      set_config_int("*", "recording_detail", init_recording);
      uvm_reg::include_coverage("*", UVM_CVR_ALL);
      // Set default sequence of sequencer to be test_seq
      uvm_config_db#(uvm_object_wrapper)::set(this,
        "*uenv.seqr.run_phase", "default_sequence",
        test_seq::type_id::get());
      // Create register model
	  `ifdef OLD_VERSION_CODE_SUPPORT
	model = APB_SUBSYTEM_regs_t::type_id::create("model",this);
	`else
      model = APB_SUBSYTEM_regs_vendor_spiritconsortium_org_library_uvm_reg_ex_version_1_4::type_id::create("model",this);
      `endif
	model.build();
      model.lock_model();
      model.set_hdl_path_root("tb_top");   
	model.set_coverage(UVM_CVR_ALL); //include all coverages 
      // Point the sequence to work on a register data-base model
      uvm_config_db#(uvm_reg_block)::set(uvm_root::get(), 
        "*uenv.seqr.*", "model", model);
      // Create UVC
      uenv = uvc_pkg::uvc_env#(virtual uvc_intf)::type_id::create("uenv", this);
      // Create Adapter Class
      reg2uvc=reg2uvc_adapter::type_id::create("reg2uvc");
      // Create predictor
      predictor = uvm_reg_predictor#(uvc_pkg::transaction)::type_id::create("predictor", this);
    endfunction
  
    virtual function void connect_phase(uvm_phase phase);
      super.connect_phase(phase);
      // Set model's sequencer and adapter sequence
      model.default_map.set_sequencer(uenv.seqr, reg2uvc);
      uenv.drv.vif=tb_top.pif;
      // Predictor part
      predictor.map=model.default_map;
      predictor.adapter=reg2uvc;
      uenv.drv.item_collected_port.connect(predictor.bus_in);
    endfunction

    function void end_of_elaboration_phase(uvm_phase phase);
      super.end_of_elaboration_phase(phase);
      model.reset();
      //uvm_default_printer=uvm_default_line_printer;
      //this.print();
      model.print();
    endfunction

  function void report_phase(uvm_phase phase);
    //uvm_report_server svr;
    //svr = _global_reporter.get_report_server();
    //svr.summarize();
    //if (svr.get_severity_count(UVM_FATAL) + svr.get_severity_count(UVM_ERROR) == 0)
    //  $write("** UVM TEST PASSED **\n");
    //else
    //  $write("!! UVM TEST FAILED !!\n");
  endfunction

    `uvm_component_utils(test)
    function new(string name, uvm_component parent=null);
       super.new(name,parent);
    endfunction
  endclass

