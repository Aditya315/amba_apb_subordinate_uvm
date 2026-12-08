/*------------------------------------------------------------
            Basic defines regarding Configurations
------------------------------------------------------------*/
`define ADDR_WIDTH	 8
`define DATA_WIDTH	32
`define RST_CYCLE    3
`define TRUE         1
`define FALSE        0
`define RST_VALUE    0

/*------------------------------------------------------------
            Basic Defines regarding Operation Type
------------------------------------------------------------*/
typedef enum    {
                RESET,      // RESET -> 0
                WRITE,      // WRITE -> 1
                READ,       // READ  -> 2
                NOP         // NOP   -> 3
                } op_type;