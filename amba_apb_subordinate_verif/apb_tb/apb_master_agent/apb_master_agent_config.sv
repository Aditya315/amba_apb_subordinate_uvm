class apb_master_agent_config extends uvm_object;
    `uvm_object_utils(apb_master_agent_config)

    uvm_active_passive_enum is_Active;
    bit has_coverage;

    function new (string name = "apb_master_agent_config");
        super.new(name);
        `uvm_info(get_type_name,"is created", UVM_HIGH)
    endfunction
endclass