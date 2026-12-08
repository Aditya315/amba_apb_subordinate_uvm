class apb_base_seq extends uvm_sequence #(apb_master_seq_item);
    `uvm_object_utils(apb_base_seq)
  
    bit [`ADDR_WIDTH-1:0] addr; //user directed address
    bit [`DATA_WIDTH-1:0] data; //user directed data
    bit rand_input;
  
    function new (string name = "apb_base_seq");
        super.new(name);
        `uvm_info(get_type_name,"is created", UVM_HIGH)
    endfunction

    virtual task body();
    endtask
endclass