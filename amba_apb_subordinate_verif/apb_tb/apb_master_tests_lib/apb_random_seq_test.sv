class apb_random_seq_test extends apb_base_test;
    `uvm_component_utils(apb_random_seq_test)

    function new (string name = "apb_random_seq_test", uvm_component parent = null);
        super.new(name,parent);
        `uvm_info(get_type_name,"is created", UVM_HIGH)
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name,"build_phase is called", UVM_MEDIUM)

        apb_envCfg.has_scoreboard  = `TRUE;
        apb_m_agntCfg.has_coverage = `TRUE;
        apb_m_agntCfg.is_Active    = UVM_ACTIVE;

        uvm_config_db #(apb_env_config)::set(this,"apb_env","apb_envCfg",apb_envCfg);
        uvm_config_db #(apb_master_agent_config)::set(this,"*","apb_m_agntCfg",apb_m_agntCfg);
    endfunction

    task run_phase(uvm_phase phase);
        longint unsigned i;

        super.run_phase(phase);
        `uvm_info(get_type_name,"run_phase is called", UVM_MEDIUM)
        phase.raise_objection(this);
        
        // 1. Reset operation
        reset_operation();

        // 2. Calling random sequence for random read, write, and no operations
        for (i = 0; i < $urandom_range(256, 1000); i++) begin
            random_operation();
        end

        phase.drop_objection(this);
    endtask
endclass