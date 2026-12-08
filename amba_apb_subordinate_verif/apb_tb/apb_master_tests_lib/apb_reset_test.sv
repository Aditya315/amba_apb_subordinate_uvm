class apb_reset_test extends apb_base_test;
    `uvm_component_utils(apb_reset_test)

    function new (string name = "apb_reset_test", uvm_component parent = null);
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
        longint unsigned address_count;
        longint unsigned i;

        super.run_phase(phase);
        `uvm_info(get_type_name,"run_phase is called", UVM_MEDIUM)
        phase.raise_objection(this);
        
        // 1. Reset operation
        reset_operation();

        // 2. Read operation through all memory locations
        address_count = 1;
        address_count <<= `ADDR_WIDTH;
        for (i = 0; i < address_count; i++) begin
            read_operation(.addr(i[`ADDR_WIDTH-1:0]));
        end

        // 3. Write operation through all memory locations
        for (i = 0; i < address_count; i++) begin
            write_operation(.data('h0), .addr(i[`ADDR_WIDTH-1:0]), .rand_flag(`TRUE));
        end

        // 4. Reset operation
        reset_operation();

        // 5. Read operation through all memory locations
        for (i = 0; i < address_count; i++) begin
            read_operation(.addr(i[`ADDR_WIDTH-1:0]));
        end

        phase.drop_objection(this);
    endtask
endclass