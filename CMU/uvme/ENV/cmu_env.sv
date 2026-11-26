class env_tb extends uvm_env;
  `uvm_component_utils(env_tb)

  cmu_agent      agent_inst;
  //cmu_scoreboard sb_inst;
  //cmu_coverage   cov_inst;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    agent_inst 				= cmu_agent::type_id::create("agent_inst", this);
   // sb_inst      			= cmu_scoreboard::type_id::create("sb_inst", this);
    //cov_inst        		= cmu_coverage::type_id::create("cov_inst", this);
  endfunction : build_phase 

	
    function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
	    //agent_inst.monitor_inst.port_con1.connect(sb_inst.sb_port);
        //agent_inst.monitor_inst.port_con1.connect(cov_inst.analysis_export);
    endfunction

    
endclass
