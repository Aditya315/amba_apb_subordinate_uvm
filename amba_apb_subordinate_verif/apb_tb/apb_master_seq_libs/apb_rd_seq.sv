class apb_rd_seq extends apb_base_seq;
    `uvm_object_utils(apb_rd_seq)
    
    task body();
        apb_master_seq_item rd_seq = apb_master_seq_item::type_id::create("rd_seq");
        
        wait_for_grant();
        rd_seq.PWRITE = 1'b0;
        rd_seq.operation = READ;
        rd_seq.PWDATA = 'h0;
        rd_seq.PADDR = addr;
        send_request(rd_seq);
        wait_for_item_done();
    endtask

endclass