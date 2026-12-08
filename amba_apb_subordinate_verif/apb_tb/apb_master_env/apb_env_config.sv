class apb_env_config extends uvm_object;
    `uvm_object_utils(apb_env_config)
    bit has_scoreboard;
    function new (string name = "apb_env_config");
        super.new(name);
        `uvm_info(get_type_name,"is created", UVM_HIGH)
    endfunction
endclass