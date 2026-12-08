class apb_base_test extends uvm_test;
    `uvm_component_utils(apb_base_test)

    apb_environment         apb_env;
    apb_env_config          apb_envCfg;
    apb_master_agent_config apb_m_agntCfg;

    function new (string name = "apb_base_test", uvm_component parent = null);
        super.new(name,parent);
        `uvm_info(get_type_name,"is created", UVM_HIGH)
    endfunction
    
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name,"build_phase is called", UVM_MEDIUM)
        apb_env         = apb_environment::type_id::create("apb_env",this);
        apb_envCfg      = apb_env_config::type_id::create("apb_envCfg");
        apb_m_agntCfg   = apb_master_agent_config::type_id::create("apb_m_agntCfg");
    endfunction

    /*-----------------------------------------------------------------
                    ALL TEST SPECIFIC TASKS ARE HERE
    -----------------------------------------------------------------*/
    task reset_operation ();
        apb_reset_sequence rst_seq = apb_reset_sequence::type_id::create("rst_seq");
        rst_seq.start(apb_env.apb_m_agent.apb_mSeq);
    endtask

    task write_operation(bit [`DATA_WIDTH-1:0] data, bit [`ADDR_WIDTH-1:0] addr, bit rand_flag);
        apb_wr_seq wr_seq = apb_wr_seq::type_id::create("wr_seq");
        wr_seq.rand_input = rand_flag; //This rand_input flag will randomize only PWDATA of sequence
        wr_seq.addr = addr;
        wr_seq.data = data;
        wr_seq.start(apb_env.apb_m_agent.apb_mSeq);
    endtask
     
    task read_operation(bit [`ADDR_WIDTH-1:0] addr);
        apb_rd_seq rd_seq = apb_rd_seq::type_id::create("rd_seq");
        rd_seq.addr = addr;
        rd_seq.start(apb_env.apb_m_agent.apb_mSeq);
    endtask
    
    task random_operation();
        apb_random_seq random_seq = apb_random_seq::type_id::create("random_seq");
        random_seq.start(apb_env.apb_m_agent.apb_mSeq);
    endtask
endclass