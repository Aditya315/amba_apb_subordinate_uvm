class apb_master_monitor extends uvm_monitor;
    `uvm_component_utils(apb_master_monitor)

    virtual apb_interface apb_intf;
    uvm_analysis_port #(apb_master_seq_item) item_collect_port_mntr2scb;
    uvm_analysis_port #(apb_master_seq_item) item_collect_port_mntr2covg;

    function new (string name = "apb_master_monitor", uvm_component parent = null);
        super.new(name,parent);
        `uvm_info(get_type_name,"is created", UVM_HIGH)
    endfunction

    function void build_phase (uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name,"build_phase is called", UVM_HIGH)

        item_collect_port_mntr2scb = new("item_collect_port_mntr2scb",this);
        item_collect_port_mntr2covg = new("item_collect_port_mntr2covg",this);

        if (!uvm_config_db #(virtual apb_interface)::get(this,"","apb_intf",apb_intf))
            `uvm_fatal(get_type_name,"apb_interface not found")
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name,"run_phase is called", UVM_MEDIUM)
        fork
            monitor2scb();
            monitor2cov();
        join
    endtask
          
    task monitor2scb();
        forever begin
            apb_master_seq_item monitor2scb_item = apb_master_seq_item::type_id::create("monitor2scb_item");
            @(negedge apb_intf.PCLK);
            
            if(apb_intf.PRESETn === 0) begin
                monitor2scb_item.PRESETn = apb_intf.PRESETn;
                item_collect_port_mntr2scb.write(monitor2scb_item);
                @(negedge apb_intf.PCLK);
            end
            else begin
                /*========::IDLE STATE::=======*/
                while(apb_intf.PSEL === 1'b0) begin
                    @(negedge apb_intf.PCLK);
                end

                if (apb_intf.PSEL === 1'b1 & apb_intf.PENABLE === 1'b0) begin
                    /*========::SETUP ::=======*/
                    monitor2scb_item.PRESETn = apb_intf.PRESETn;
                    monitor2scb_item.PWRITE = apb_intf.PWRITE;
                    @(negedge apb_intf.PCLK);

                    if(apb_intf.PSEL === 1'b1 & apb_intf.PENABLE === 1'b1) begin
                        /*========::ACCESS::=======*/
                        while(apb_intf.PREADY === 1'b0) begin
                            @(negedge apb_intf.PCLK);
                        end
                        monitor2scb_item.PADDR = apb_intf.PADDR;
                        monitor2scb_item.PWDATA = apb_intf.PWDATA;
                        monitor2scb_item.PRDATA = apb_intf.PRDATA;
                        
                        item_collect_port_mntr2scb.write(monitor2scb_item);
                    end

                    else if(apb_intf.PSEL === 1'b0) `uvm_warning("MONITOR::::PROTOCOL_VIOLATION","SETUP -> IDLE Transition found")
                    else if(apb_intf.PSEL === 1'b1 & apb_intf.PENABLE === 1'b0) `uvm_warning("MONITOR::::PROTOCOL_VIOLATION","SETUP -> SETUP Transition found")
                end   
            end
        end
    endtask

    task monitor2cov();
        forever begin
            apb_master_seq_item monitor2cov_item = apb_master_seq_item::type_id::create("monitor2cov_item");
            @(negedge apb_intf.PCLK);
            monitor2cov_item.PRESETn = apb_intf.PRESETn;
			monitor2cov_item.PWRITE  = apb_intf.PWRITE;
			monitor2cov_item.PSEL    = apb_intf.PSEL;
			monitor2cov_item.PADDR   = apb_intf.PADDR;
			monitor2cov_item.PENABLE = apb_intf.PENABLE;
			monitor2cov_item.PWDATA  = apb_intf.PWDATA;
			monitor2cov_item.PREADY  = apb_intf.PREADY;
			monitor2cov_item.PRDATA  = apb_intf.PRDATA;
			item_collect_port_mntr2covg.write(monitor2cov_item);
        end
    endtask
endclass