class apb_master_coverage extends uvm_subscriber #(apb_master_seq_item);
  
    `uvm_component_utils(apb_master_coverage)
    uvm_analysis_imp #(apb_master_seq_item, apb_master_coverage) item_collect_export_mntr2covg;
    apb_master_seq_item item;
  
    covergroup CovGrp;
        PRESETn: coverpoint item.PRESETn {
                                           bins PRESETn_LOW = {0};
                                           bins PRESETn_HIGH = {1};
                                       }
        PWRITE: coverpoint item.PWRITE {
                                           bins PWRITE_LOW = {0};
                                           bins PWRITE_HIGH = {1};
                                           bins PWRITE_H2L = (1=>0);
                                           bins PWRITE_L2H = (0=>1);
                                       }
                                       
        PSEL: coverpoint item.PSEL     {
                                           bins PSEL_LOW = {0};
                                           bins PSEL_HIGH = {1};
                                           bins PSEL_H2L = (1=>0);
                                           bins PSEL_L2H = (0=>1);
                                       }
        PENABLE: coverpoint item.PENABLE {
                                           bins PENABLE_LOW = {0};
                                           bins PENABLE_HIGH = {1};
                                           bins PENABLE_H2L = (1=>0);
                                           bins PENABLE_L2H = (0=>1);
                                       }
                                       
        PADDR: coverpoint item.PADDR   {   bins PADDR[] = {[0:(2**(`ADDR_WIDTH)-1)]};}

        PWDATA: coverpoint item.PWDATA {   bins PWDATA[4] = {[0:$]};}
        
        PRDATA: coverpoint item.PRDATA {   bins PRDATA[4] = {[0:$]};}
        
        PREADY: coverpoint item.PREADY {
                                           bins PREADY_LOW = {0};
                                           bins PREADY_HIGH = {1};
                                           bins PREADY_H2L = (1=>0);
                                           bins PREADY_L2H = (0=>1);
                                       }
        
        read_access_state: cross PRESETn, PWRITE, PSEL, PENABLE, PADDR, PRDATA, PREADY{
                                           ignore_bins pready = binsof(PREADY.PREADY_LOW) || binsof(PREADY.PREADY_H2L) || binsof(PREADY.PREADY_L2H);
                                           ignore_bins prst = binsof(PRESETn.PRESETn_LOW);
                                           ignore_bins pwr = binsof(PWRITE.PWRITE_HIGH) || binsof(PWRITE.PWRITE_H2L) || binsof(PWRITE.PWRITE_L2H);
                                           ignore_bins psel = binsof(PSEL.PSEL_LOW) || binsof(PSEL.PSEL_H2L) || binsof(PSEL.PSEL_L2H);
                                           ignore_bins pen = binsof(PENABLE.PENABLE_LOW) || binsof(PENABLE.PENABLE_H2L) || binsof(PENABLE.PENABLE_L2H);
                                       }
        write_access_state: cross PRESETn, PWRITE, PSEL, PENABLE, PADDR, PWDATA, PREADY{
                                           ignore_bins pready = binsof(PREADY.PREADY_LOW) || binsof(PREADY.PREADY_H2L) || binsof(PREADY.PREADY_L2H);
                                           ignore_bins prst = binsof(PRESETn.PRESETn_LOW);
                                           ignore_bins pwr = binsof(PWRITE.PWRITE_LOW) || binsof(PWRITE.PWRITE_H2L) || binsof(PWRITE.PWRITE_L2H);
                                           ignore_bins psel = binsof(PSEL.PSEL_LOW) || binsof(PSEL.PSEL_H2L) || binsof(PSEL.PSEL_L2H);
                                           ignore_bins pen = binsof(PENABLE.PENABLE_LOW) || binsof(PENABLE.PENABLE_H2L) || binsof(PENABLE.PENABLE_L2H);
                                       }
    endgroup
  
    function new (string name = "apb_master_coverage", uvm_component parent = null);
        super.new(name,parent);
        `uvm_info(get_type_name,"is created", UVM_HIGH)
        CovGrp = new();
    endfunction

    function void build_phase (uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name,"build_phase is called", UVM_HIGH)
        item_collect_export_mntr2covg = new("item_collect_export_mntr2covg",this);
    endfunction

    function void write (apb_master_seq_item t);
        item = t;
        fork
            CovGrp.sample();
        join_none
    endfunction

endclass