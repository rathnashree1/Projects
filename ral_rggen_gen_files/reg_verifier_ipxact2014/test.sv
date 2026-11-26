//----------------------------------------------------------------------
//   Copyright 2010-2011 Cadence Design Systems, Inc.
//   All Rights Reserved Worldwide
//
//   Licensed under the Apache License, Version 2.0 (the
//   "License"); you may not use this file except in
//   compliance with the License.  You may obtain a copy of
//   the License at
//
//       http://www.apache.org/licenses/LICENSE-2.0
//
//   Unless required by applicable law or agreed to in
//   writing, software distributed under the License is
//   distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
//   CONDITIONS OF ANY KIND, either express or implied.  See
//   the License for the specific language governing
//   permissions and limitations under the License.
//----------------------------------------------------------------------

/*
   This test demoes how a sequence can access registers backsdoor or frontdoor
   This test-sequence does the fllowing :

   Aa) Randomize full block. Backdoor update block
   Ab) Backdoor mirror block. Expect no error
*/

module test_top();

  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import my_pkg::*;
  import uvc_pkg::*;

  // User register sequence
  class test_seq extends uvm_reg_sequence;
     // The register model on which the sequence work 
     uvm_reg_block model;
     uvm_reg r[$];
     uvm_mem m[$];
     byte cur_value;
     uvm_mem_walk_seq mem_seq;

     // Drive all registers inside model
     virtual task body();
       uvm_status_e status;
       bit [63:0] data;
       // Raising one objection
       if (starting_phase!=null) starting_phase.raise_objection(this);
       // get 'model'.
       if(!model && !(uvm_config_db#(uvm_reg_block)::get(uvm_root::get(), get_full_name(), "model", model)))
         `uvm_fatal("TEST_SEQ", $sformatf(
         "Sequence %s's container is not set. Cannot continue. Exiting..", get_full_name()))

       model.get_registers(r);
	

       `uvm_info("TEST_SEQ", "<><><><><><><><><><><><><><><><><><><><><><><>", UVM_LOW)
       `uvm_info("TEST_SEQ", "  Starting Test Sequence", UVM_LOW)
       `uvm_info("TEST_SEQ", $sformatf("  Number of Registers = %0d", r.size()), UVM_LOW)
       `uvm_info("TEST_SEQ", "<><><><><><><><><><><><><><><><><><><><><><><>\n", UVM_LOW)

       data=32'h00002222;

	foreach(r[i]) begin
         r[i].write(status,data, UVM_BACKDOOR, .parent(this));
       end
	foreach(r[i]) begin
         r[i].mirror(status,UVM_CHECK , .parent(this));
       end

       `uvm_info("TEST_SEQ", "<><><><><><><><><- PART Aa -><><><><><><><><><><><>", UVM_LOW)
       `uvm_info("TEST_SEQ", " Randomize full block. Backdoor update block", UVM_LOW)
       `uvm_info("TEST_SEQ", " Randomizing using constraints", UVM_LOW)
       `uvm_info("TEST_SEQ", "<><><><><><><><><><><><><><><><><><><><><><><><><>", UVM_LOW)
       void'(model.randomize());
       // Cover the block
       model.sample_values();
       foreach(r[i]) begin
         r[i].update(status, UVM_BACKDOOR, .parent(this));
       end
       check_regs();

       `uvm_info("TEST_SEQ", "<><><><><><><><><- PART Ab -><><><><><><><><><><><>", UVM_LOW)
       `uvm_info("TEST_SEQ", " Backdoor mirror block. Expect no error", UVM_LOW)
       `uvm_info("TEST_SEQ", "<><><><><><><><><><><><><><><><><><><><><><><><><>", UVM_LOW)
       foreach(r[i])
         r[i].mirror(status, UVM_CHECK, UVM_BACKDOOR, .parent(this));
       check_regs();

       // dropping one objection
       if (starting_phase!=null) starting_phase.drop_objection(this);
     endtask : body
     
     task check_regs();
       uvm_reg_data_t data; int status;
       foreach(r[i])
       begin
         r[i].peek(status, data);
         if(r[i].get()!==data)
           `uvm_error("TEST_SEQ", $sformatf(
             "Registers mismatched. [%s] Shadow=0x%0x, DUT=0x%0x\n", 
               r[i].get_name(), r[i].get(), data))
         else
           `uvm_info("TEST_SEQ", $sformatf("Registers matched. [%s] Shadow=0x%0x DUT=0x%0x", 
             r[i].get_name(), r[i].get(), data), UVM_LOW)
       end
       $display();
       $display();
       cur_value=0;
     endtask

     `uvm_object_utils(test_seq)
     function new(string name="test_seq");
       super.new(name);
     endfunction : new
  endclass : test_seq

  class reg2uvc_adapter extends uvm_reg_adapter;
  
    virtual function uvm_sequence_item reg2bus(const ref uvm_reg_bus_op rw);
      uvc_pkg::transaction txn = transaction::type_id::create("txn");
      txn.dir = rw.kind;
      txn.addr = rw.addr;
      txn.data = rw.data;
      return txn;
    endfunction
  
    virtual function void bus2reg(uvm_sequence_item bus_item, ref uvm_reg_bus_op rw);
      uvc_pkg::transaction txn;
      if (!$cast(txn,bus_item)) begin 
        `uvm_fatal("NOT_TXN_TYPE","Provided bus_item not correct type")
        return;
      end
      rw.kind = txn.dir;
      rw.addr = txn.addr;
      rw.data = txn.data;
      rw.status = UVM_IS_OK;
    endfunction

  function new(input string name="reg2uvc_adapter");
    super.new(name);
  endfunction

    `uvm_object_utils(reg2uvc_adapter)
  endclass

  class test extends uvm_test;
   `ifdef OLD_VERSION_CODE_SUPPORT
    APB_SUBSYTEM_regs_t model;
	`else
    APB_SUBSYTEM_regs_vendor_ipxactconsortium_org_library_uvm_reg_ex_version_1_4 model; 
	`endif 
    //APB_SUBSYTEM_regs_t model; 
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
	  `ifdef OLD_VERSION_CODE_SUPPORT
	model = APB_SUBSYTEM_regs_t::type_id::create("model",this);
	`else
      model = APB_SUBSYTEM_regs_vendor_ipxactconsortium_org_library_uvm_reg_ex_version_1_4::type_id::create("model",this);
      `endif
      // Create register model
      //model = APB_SUBSYTEM_regs_t::type_id::create("model",this);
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
      model.default_map.set_base_addr('h4000);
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

  initial run_test("test");

  // Controlling messages
  // Make library mismatch error a warning. Because errors are deliberate
  class my_catcher extends uvm_report_catcher;
     static int seen = 0;
     virtual function action_e catch();
       string txt = get_message();
       if (get_severity() == UVM_ERROR && get_id() == "RegModel") begin
         if(!uvm_re_match(".*does not match mirrored value.*", txt)) begin
            set_severity(UVM_INFO);
            set_action(UVM_DISPLAY);
            return THROW;
         end
       end
       return THROW;
     endfunction
  endclass

  my_catcher c = new;
  initial uvm_report_cb::add(null, c);
endmodule
