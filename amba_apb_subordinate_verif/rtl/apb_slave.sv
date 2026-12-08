`ifndef ADDR_WIDTH
  `define ADDR_WIDTH 32
`endif
`ifndef DATA_WIDTH
  `define DATA_WIDTH 32
`endif

module apb_slave #(
    parameter int NUM_REGS = 16   // number of word-addressable registers
)(
    input  wire                      PCLK,
    input  logic                     PRESETn,
    input  logic [`ADDR_WIDTH-1:0]   PADDR,
    input  logic                     PWRITE,
    input  logic                     PSEL,
    input  logic                     PENABLE,
    input  logic [`DATA_WIDTH-1:0]   PWDATA,
    output logic                     PREADY,
    output logic [`DATA_WIDTH-1:0]   PRDATA
);

    // ------------------------------------------------------------------
    // Local parameters
    // ------------------------------------------------------------------
    localparam int BYTE_OFF = $clog2(`DATA_WIDTH/8);
    localparam int IDX_W    = (NUM_REGS > 1) ? $clog2(NUM_REGS) : 1;

    // ------------------------------------------------------------------
    // Internal signals
    // ------------------------------------------------------------------
    logic [`DATA_WIDTH-1:0] regs [NUM_REGS];
    logic [IDX_W-1:0]       reg_idx;
    logic                   addr_valid;
    logic                   access_phase;
    logic                   wr_en;
    logic [`DATA_WIDTH-1:0] rdata;

    // ------------------------------------------------------------------
    // Phase / address decode
    // ------------------------------------------------------------------
    assign access_phase = PSEL & PENABLE;
    assign reg_idx      = PADDR[BYTE_OFF +: IDX_W];
    assign addr_valid   = (PADDR[`ADDR_WIDTH-1:BYTE_OFF] < NUM_REGS);

    // ------------------------------------------------------------------
    // Zero wait-state transfer
    // ------------------------------------------------------------------
    assign PREADY = access_phase;

    // ------------------------------------------------------------------
    // Write (commit in ACCESS phase)
    // ------------------------------------------------------------------
    assign wr_en = access_phase & PWRITE & addr_valid;

    always_ff @(posedge PCLK or negedge PRESETn) begin
        if (!PRESETn) begin
            for (int i = 0; i < NUM_REGS; i++)
                regs[i] <= '0;
        end
        else if (wr_en) begin
            regs[reg_idx] <= PWDATA;
        end
    end

    // ------------------------------------------------------------------
    // Read (combinational, valid when PREADY is high)
    // ------------------------------------------------------------------
    assign rdata  = addr_valid ? regs[reg_idx] : '0;
    assign PRDATA = (PSEL & ~PWRITE) ? rdata : '0;

endmodule