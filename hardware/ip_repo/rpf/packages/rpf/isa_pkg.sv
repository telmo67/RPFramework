`ifndef ISA_PKG
`define ISA_PKG

`include "rpf_pkg.sv"

package isa_pkg;

    // Sizes
    localparam int unsigned INSTR_SIZE     = 64;
    localparam int unsigned INSTR_NUM      = 13; 

    localparam int unsigned OPCODE_SIZE    = 4;
    localparam int unsigned TYPE_SIZE      = 3;
    localparam int unsigned ATTR_SIZE      = 3;
    localparam int unsigned ADDR_SIZE      = 44;  
    localparam int unsigned SIZE_SIZE      = 3;
    localparam int unsigned ID_SIZE        = 7; // TODO: Size cannot be bigger than 128. Find a way to block that.

    localparam int unsigned SNP_ATTR_SIZE  = 3;
    localparam int unsigned SNP_TYPE_SIZE  = 3;
    localparam int unsigned RD_TYPE_SIZE   = 3;
    localparam int unsigned WR_TYPE_SIZE   = 3;
    localparam int unsigned CLN_TYPE_SIZE  = 2;
    localparam int unsigned MAKE_TYPE_SIZE = 1;
    localparam int unsigned BRR_TYPE_SIZE  = 1; 
    
    // Opcodes
    typedef enum logic [OPCODE_SIZE-1:0] {
        IssueMemRd   = 4'h0,
        IssueMemWr   = 4'h1,
        IssueCohRd   = 4'h2,
        IssueCohWr   = 4'h3,
        IssueBrr     = 4'h4,
        IssueCln     = 4'h5,
        IssueMake    = 4'h6,
        IssueEvict   = 4'h7,
        SniffSnp     = 4'h8,
        EndSniff     = 4'h9,
        ChnSniff     = 4'hA
    } opcode_t;

    // Size
    typedef logic [SIZE_SIZE-1:0]       size_t;

    function automatic int unsigned size_to_bytes(size_t s);
        return 1 << s;
    endfunction

    // Atributes
    typedef struct packed  {
        logic privileged;
        logic non_secure;
        logic instr_access;
    } trans_attr_t;

    // Snoop Atributes
    typedef struct packed {
        logic all_types;
        logic all_addr;
        logic oneshot;
    } snp_attr_t;

    // Snoop Types
    typedef enum logic [SNP_TYPE_SIZE-1:0] {
        Snp_ReadOnce            = 3'h0,
        Snp_ReadShared          = 3'h1,
        Snp_ReadClean           = 3'h2,
        Snp_ReadNotSharedDirty  = 3'h3,
        Snp_ReadUnique          = 3'h4,
        Snp_CleanShared         = 3'h5,
        Snp_CleanInvalid        = 3'h6,
        Snp_MakeInvalid         = 3'h7
    } snp_type_t;
     
    // Read Types
    typedef enum logic [RD_TYPE_SIZE-1:0] {
        ReadNoSnoop         = 3'h0,
        ReadOnce            = 3'h1,
        ReadShared          = 3'h2,
        ReadClean           = 3'h3,
        ReadNotSharedDirty  = 3'h4,
        ReadUnique          = 3'h5
    } rd_type_t;

    // Write Types
    typedef enum logic [WR_TYPE_SIZE-1:0] {
        WriteNoSnoop        = 3'h0,
        WriteUnique         = 3'h1,
        WriteLineUnique     = 3'h2,
        WriteClean          = 3'h3, 
        WriteBack           = 3'h4
    } wr_type_t;

    // Clean Type
    typedef enum logic [CLN_TYPE_SIZE-1:0] {
        CleanUnique         = 2'h0,
        CleanShared         = 2'h1,
        CleanInvalid        = 2'h2
    } cln_type_t;

    // Make Type
    typedef enum logic [MAKE_TYPE_SIZE-1:0] {
        MakeUnique          = 1'h0,
        MakeInvalid         = 1'h1
    } make_type_t;

    // Barrier Type
    typedef enum logic [BRR_TYPE_SIZE-1:0] {
        MemBarrier          = 1'b0,
        SyncBarrier         = 1'b1
    } brr_type_t;

    // Instruction Format

    typedef logic [TYPE_SIZE-1:0]       type_t;
    typedef logic [ADDR_SIZE-1:0]       addr_t;
    typedef logic [ATTR_SIZE-1:0]       attr_t;
    typedef logic [ID_SIZE-1:0]         id_t;

    typedef struct packed {
        opcode_t    op;
        type_t      i_type;
        attr_t      attr;
        addr_t      addr;
        size_t      size;
        id_t        id;
    } instr_t;

    // Instruction Response

    localparam int unsigned RESP_TYPE_SIZE = 2;

    typedef enum logic [RESP_TYPE_SIZE-1:0] { 
        NONE_TYPE       = 2'h0, 
        DATA_TYPE       = 2'h1,
        COMPLETION_TYPE = 2'h2,
        ID_TYPE         = 2'h3
    } resp_type_t;

    typedef struct packed {
        resp_type_t                 resp_type;
        rpf_pkg::data_transfer_t    data;
        logic                       error;
        id_t                        id;
    } resp_t;

endpackage

`endif
