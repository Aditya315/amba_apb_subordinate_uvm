class apb_master_agent extends uvm_agent;
    `uvm_component_utils(apb_master_agent)
    apb_master_driver       apb_mDriver;
    apb_master_monitor      apb_mMonitor;
    apb_master_agent_config apb_m_agntCfg;
    apb_master_coverage     apb_mCovg;
    apb_master_sequencer    apb_mSeq;
    
    function new (string name = "apb_master_agent", uvm_component parent = null);
        super.new(name,parent);
        `uvm_info(get_type_name,"is created", UVM_HIGH)
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name,"build_phase is called", UVM_MEDIUM)
        //==================::GETTING CONFIG_DB HERE::=======================
        if (!uvm_config_db #(apb_master_agent_config)::get(this,"","apb_m_agntCfg",apb_m_agntCfg))
            `uvm_error(get_type_name,"apb_master_agent_config not found")

        //==================::CREATE DRIVER,SEQ,MNTR::=======================
        apb_mMonitor = apb_master_monitor::type_id::create("apb_mMonitor",this);
        if (apb_m_agntCfg.is_Active == UVM_ACTIVE) begin
            apb_mSeq    = apb_master_sequencer::type_id::create("apb_mSeq",this);
            apb_mDriver = apb_master_driver::type_id::create("apb_mDriver",this);
        end
        else `uvm_warning(get_type_name,"doesn't have any ACTIVE AGENT")
        
        //==================:: CREATE COVERAGE HERE ::=======================
        if (apb_m_agntCfg.has_coverage == `TRUE)
            apb_mCovg   = apb_master_coverage::type_id::create("apb_mCovg",this);
        else `uvm_warning(get_type_name,"doesn't have any COVERAGE")
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name,"connect_phase is called", UVM_MEDIUM)
        if (apb_m_agntCfg.is_Active == UVM_ACTIVE)
            apb_mDriver.seq_item_port.connect(apb_mSeq.seq_item_export);
        if (apb_m_agntCfg.has_coverage == `TRUE)
            apb_mMonitor.item_collect_port_mntr2covg.connect(apb_mCovg.item_collect_export_mntr2covg);
    endfunction
endclass
