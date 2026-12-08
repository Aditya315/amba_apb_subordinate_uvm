module tb_top;
    `include "uvm_macros.svh"
    import uvm_pkg::*;
    import apb_test_pkg::*;

    /*----------------------------------------------------
                    CLOCK CALCULATION
    ----------------------------------------------------*/
    int     clkFreq;
    real    halfperiod;
    initial begin
        if ($value$plusargs ("clkFreq=%0d",clkFreq)) begin
            if ($test$plusargs("ghz"))      halfperiod = (0.5/clkFreq);     //directly converts ghz to ns
            else if ($test$plusargs("mhz")) halfperiod = (500/clkFreq);     //directly converts mhz to ns
            else if ($test$plusargs("khz")) halfperiod = (500000/clkFreq);  //directly converts khz to ns
            else halfperiod = 5;                                            //default is 5 ns
        end
        else halfperiod = 5;                                                //default is 5 ns
    end
    /*----------------------------------------------------
                    CLOCK GENERATION
    ----------------------------------------------------*/
    bit     PCLK;
    initial begin
        forever #halfperiod PCLK = ~PCLK;
    end

    apb_interface apb_intf(PCLK);

    apb_slave dut(
                        .PCLK       (PCLK),
                        .PRESETn    (apb_intf.PRESETn),
                        .PADDR      (apb_intf.PADDR),
                        .PWRITE     (apb_intf.PWRITE),
                        .PSEL       (apb_intf.PSEL),
                        .PENABLE    (apb_intf.PENABLE),
                        .PWDATA     (apb_intf.PWDATA),
                        .PREADY     (apb_intf.PREADY),
                        .PRDATA     (apb_intf.PRDATA)
    );

    initial begin
        uvm_config_db #(virtual apb_interface)::set(null,"uvm_test_top.apb_env.apb_m_agent.*","apb_intf",apb_intf);
        run_test();
    end
    initial begin
        $dumpfile("apb_dump.vcd");
        $dumpvars(0,tb_top);
    end
endmodule