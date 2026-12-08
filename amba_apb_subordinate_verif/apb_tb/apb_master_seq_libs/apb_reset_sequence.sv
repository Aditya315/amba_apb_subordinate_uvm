class apb_reset_sequence extends apb_base_seq;
    `uvm_object_utils(apb_reset_sequence)
    apb_master_seq_item rst_req;

    task body ();
        `uvm_info(get_type_name,"reset_sequence is called", UVM_FULL)
        rst_req = apb_master_seq_item::type_id::create("rst_req");
        wait_for_grant();
        rst_req.operation = RESET;
        send_request(rst_req);
        wait_for_item_done();
    endtask

endclass