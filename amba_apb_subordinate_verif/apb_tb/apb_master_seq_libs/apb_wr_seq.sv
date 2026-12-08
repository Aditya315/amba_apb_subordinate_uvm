class apb_wr_seq extends apb_base_seq;
    `uvm_object_utils(apb_wr_seq)

    task body();
        apb_master_seq_item wr_seq = apb_master_seq_item::type_id::create("wr_seq");
        wait_for_grant();
        
        if(rand_input) begin
            void'(wr_seq.randomize with {
                                    operation == WRITE;
                                    PADDR == addr;
                                    PWRITE == 1'b1;
                                  }); //data randomized only
        end
        else begin //User directed values
            wr_seq.operation = WRITE;
            wr_seq.PADDR = addr;
            wr_seq.PWDATA = data;
            wr_seq.PWRITE = 1'b1;
        end
        
        send_request(wr_seq);
        wait_for_item_done();
       
    endtask
endclass