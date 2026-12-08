class apb_random_seq extends apb_base_seq;
    `uvm_object_utils(apb_random_seq)
    
    task body();
        apb_master_seq_item random_req = apb_master_seq_item::type_id::create("random_req");
        wait_for_grant();

        void'(random_req.randomize() with {
                                    PADDR inside {[0:(2**`ADDR_WIDTH)-1]};
                                    operation inside {WRITE, READ, NOP};
                                    (operation == WRITE) -> (PWRITE == 1'b1);
                                    (operation == READ)  -> (PWRITE == 1'b0);
                                  });                
        send_request(random_req);
        wait_for_item_done();
    endtask
endclass