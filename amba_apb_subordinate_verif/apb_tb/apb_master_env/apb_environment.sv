class apb_environment extends uvm_env;
    `uvm_component_utils(apb_environment)
    apb_scoreboard          apb_scb;
    apb_master_agent        apb_m_agent;
    apb_env_config          apb_envCfg;
    apb_master_agent_config apb_m_agntCfg;

    function new (string name = "apb_environment", uvm_component parent = null);
        super.new(name,parent);
        `uvm_info(get_type_name,"is created", UVM_HIGH)
    endfunction

    function void build_phase (uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name,"build_phase is called", UVM_MEDIUM)
        //==================::GETTING CONFIG_DB HERE::=======================
        if (!uvm_config_db #(apb_env_config)::get(this,"","apb_envCfg",apb_envCfg))
            `uvm_error(get_type_name,"apb_env_config not found")
        if (!uvm_config_db #(apb_master_agent_config)::get(this,"","apb_m_agntCfg",apb_m_agntCfg))
            `uvm_error(get_type_name,"apb_master_agent_config not found")
        //==================::    SCB CREATION      ::=======================
        if (apb_envCfg.has_scoreboard == `TRUE)
            apb_scb     = apb_scoreboard::type_id::create("apb_scb",this);
        else `uvm_warning(get_type_name,"doesn't have any SCOREBOARD")
        //==================::   AGENT CREATION     ::=======================
        if (apb_m_agntCfg.is_Active == UVM_ACTIVE)
            apb_m_agent = apb_master_agent::type_id::create("apb_m_agent",this);
        else `uvm_warning(get_type_name,"doesn't have any ACTIVE AGENT")
    endfunction

    function void connect_phase (uvm_phase phase);
        super.connect_phase(phase);
        if (apb_envCfg.has_scoreboard == `TRUE && apb_m_agntCfg.is_Active == UVM_ACTIVE) begin
            apb_m_agent.apb_mMonitor.item_collect_port_mntr2scb.connect(apb_scb.item_collect_export_mntr2scb);
        end
    endfunction

endclass