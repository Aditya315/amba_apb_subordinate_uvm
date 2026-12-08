class apb_master_driver extends uvm_driver #(apb_master_seq_item);
    `uvm_component_utils(apb_master_driver)
    
    virtual apb_interface apb_intf;

    function new (string name = "apb_master_driver", uvm_component parent = null);
        super.new(name,parent);
        `uvm_info(get_type_name,"is created", UVM_HIGH)
    endfunction
    
    function void build_phase (uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name,"build_phase is called", UVM_HIGH)
        if (!uvm_config_db #(virtual apb_interface)::get(this,"","apb_intf",apb_intf))
            `uvm_fatal(get_type_name,"apb_interface not found")
    endfunction

    task run_phase (uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name,"run_phase is called", UVM_MEDIUM)
        forever begin
            seq_item_port.get_next_item(req);
            if      (req.operation == RESET) reset_task();
            else if (req.operation == READ | req.operation == WRITE) transaction_task(req);
            else if (req.operation == NOP) no_operation_task();
            else    `uvm_fatal(get_type_name," NO TASK IS CALLED")
            seq_item_port.item_done();
        end
    endtask

    task reset_task();
        `uvm_info(get_type_name,"reset_task is called", UVM_DEBUG)
        apb_intf.PRESETn <=  'b0;
        apb_intf.PADDR   <=  'b0;
        apb_intf.PWRITE  <= 1'b0;
        apb_intf.PSEL    <= 1'b0;
        apb_intf.PENABLE <= 1'b0;
        apb_intf.PWDATA  <=  'b0;
        repeat (`RST_CYCLE) @(negedge apb_intf.PCLK);
        apb_intf.PRESETn <= 1'b1;
    endtask: reset_task

    task transaction_task (apb_master_seq_item req);
        `uvm_info(get_type_name,"transaction_task is called", UVM_DEBUG)
        /*========::SETUP ::=======*/
        apb_intf.PADDR   <= req.PADDR;
        apb_intf.PWRITE  <= req.PWRITE;
        apb_intf.PSEL    <= 1'b1;
        apb_intf.PENABLE <= 1'b0;
        if (req.operation == WRITE)
            apb_intf.PWDATA  <= req.PWDATA;
        @(negedge apb_intf.PCLK);
        /*========::ACCESS::=======*/
        do begin
            apb_intf.PENABLE <= 1'b1;
            @(negedge apb_intf.PCLK);
        end while (apb_intf.PREADY !== 1'b1);
    endtask: transaction_task

    task no_operation_task();
        `uvm_info(get_type_name,"no_operation_task is called", UVM_DEBUG)
        /*========::IDLE  ::=======*/
        apb_intf.PWRITE  <= 1'b0;
        apb_intf.PSEL    <= 1'b0;
        apb_intf.PENABLE <= 1'b0;
        @(negedge apb_intf.PCLK);
    endtask: no_operation_task
endclass