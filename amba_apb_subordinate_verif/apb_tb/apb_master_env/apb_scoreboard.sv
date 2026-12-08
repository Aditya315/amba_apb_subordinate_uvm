class apb_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(apb_scoreboard)
    uvm_analysis_imp #(apb_master_seq_item, apb_scoreboard) item_collect_export_mntr2scb;

    logic [`DATA_WIDTH - 1 : 0 ] exp_data[bit [`ADDR_WIDTH - 1 : 0 ]] = '{default:`RST_VALUE}; 
    logic [`DATA_WIDTH - 1 : 0 ] act_data[bit [`ADDR_WIDTH - 1 : 0 ]];
    
    int pass_count = 0;
    int fail_count = 0;

    function new (string name = "apb_scoreboard", uvm_component parent = null);
        super.new(name,parent);
        `uvm_info(get_type_name,"is created", UVM_HIGH)
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name, "build_phase is called", UVM_LOW);
        item_collect_export_mntr2scb = new("item_collect_export_mntr2scb", this);
    endfunction

    function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        `uvm_info("REPORT_PHASE_SCB",$sformatf("\n\n\n\t\t\t\t\t   SUMMARY REPORT\n\t\t\t\t\t####################\n\t\t\t\t\tTOTAL       :: [%0d]\n\t\t\t\t\tPASSED COUNT:: [%0d]\n\t\t\t\t\tFAILED COUNT:: [%0d]\n\t\t\t\t\t####################",pass_count+fail_count,pass_count, fail_count), UVM_NONE)
    endfunction

    /*                      Reference-Model             
        if reset, clear the expected data array
        if write, update the expected data array with the written data
        if read, compare the expected data with the actual data and report the result
    */
    function void write(apb_master_seq_item item);
        if (item.PRESETn === 0) begin
            exp_data.delete();
        end
        else begin
            if (item.PWRITE === 1) begin
                exp_data[item.PADDR] = item.PWDATA;
            end
            if (item.PWRITE === 0) begin
                act_data[item.PADDR] = item.PRDATA;
                compare(.addr(item.PADDR));
            end
        end
    endfunction

    function void compare(bit [`ADDR_WIDTH-1:0] addr);
        if (exp_data[addr] === act_data[addr]) begin
            `uvm_info("SCB_COMP_FUNC", $sformatf("[%0t] PASSED addr = %0d act = %0h, exp = %0h",$realtime, addr, act_data[addr], exp_data[addr]), UVM_NONE)
            pass_count++;
        end
        else begin
            `uvm_error("SCB_COMP_FUNC",$sformatf("[%0t] FAILED addr = %0d act = %0h, exp = %0h",$realtime, addr, act_data[addr], exp_data[addr]))
            fail_count++;
        end
    endfunction
endclass