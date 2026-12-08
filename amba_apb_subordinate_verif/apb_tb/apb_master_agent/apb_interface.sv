interface apb_interface (input wire PCLK);
    logic                       PRESETn;
    logic   [`ADDR_WIDTH-1:0]   PADDR;
    logic                       PWRITE;
    logic                       PSEL;
    logic                       PENABLE;
    logic   [`DATA_WIDTH-1:0]   PWDATA;
    logic                       PREADY;
    logic   [`DATA_WIDTH-1:0]   PRDATA;
endinterface