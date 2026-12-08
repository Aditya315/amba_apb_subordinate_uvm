class apb_master_seq_item extends uvm_sequence_item;
            logic                       PRESETn;
    rand    logic   [`ADDR_WIDTH-1:0]   PADDR;
            logic                       PSEL;
            logic                       PENABLE;
    rand    logic                       PWRITE;
    rand    logic   [`DATA_WIDTH-1:0]   PWDATA;
            logic                       PREADY;
            logic   [`DATA_WIDTH-1:0]   PRDATA;
    rand    op_type                     operation;
    
    `uvm_object_utils_begin(apb_master_seq_item)
        `uvm_field_int  ( PRESETn ,UVM_ALL_ON) 
        `uvm_field_int  ( PADDR   ,UVM_ALL_ON)
        `uvm_field_int  ( PSEL    ,UVM_ALL_ON) 
        `uvm_field_int  ( PENABLE ,UVM_ALL_ON) 
        `uvm_field_int  ( PWRITE  ,UVM_ALL_ON) 
        `uvm_field_int  ( PWDATA  ,UVM_ALL_ON) 
        `uvm_field_int  ( PREADY  ,UVM_ALL_ON) 
        `uvm_field_int  ( PRDATA  ,UVM_ALL_ON)
        `uvm_field_enum ( op_type ,operation ,UVM_ALL_ON)
    `uvm_object_utils_end

    function new (string name = "apb_master_seq_item");
        super.new(name);
        `uvm_info(get_type_name,"is created", UVM_MEDIUM)
    endfunction
endclass