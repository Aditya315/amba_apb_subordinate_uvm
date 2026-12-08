package apb_test_pkg;
    `include    "uvm_macros.svh"
    import      uvm_pkg::*;
    import      apb_master_agent_pkg::apb_master_agent_config;
    import      apb_env_pkg::*;
    import      apb_seq_pkg::*;

    /*-------------------------------------------------------
        ALL TESTS ARE ADDED:: FROM BASE TEST TO OTHER TESTS
    -------------------------------------------------------*/
    `include "apb_base_test.sv"
    `include "apb_reset_test.sv"
    `include "apb_random_seq_test.sv"
endpackage