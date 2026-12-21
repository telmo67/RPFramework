`ifndef SNP_MONITOR_PKG
`define SNP_MONITOR_PKG

package snp_monitor_pkg; 

    typedef enum logic [1:0] {
        FREE,
        ACTIVE,
        DELETED,
        COMPLETED
    } wp_state_t;

    typedef enum logic [1:0] { 
        ADD,
        REMOVE,
        EDIT
    } monitor_op_t;

    typedef struct packed {
        wp_state_t                      state;
        rpf_ci_pkg::acaddr_t            addr;
        logic                           all_addr;
        ace_pkg::acsnoop_t              s_type;
        logic                           all_type;
        isa_pkg::size_t                 size;
        logic                           oneshot;
    } wp_entry_t;

    typedef struct packed {
        monitor_op_t                    op;
        rpf_ci_pkg::acaddr_t            addr;
        logic                           all_addr;
        ace_pkg::acsnoop_t              s_type;
        logic                           all_type;
        isa_pkg::size_t                 size;
        isa_pkg::id_t                   id;
        logic                           oneshot;
    } snp_mon_req_t;

    typedef struct packed {
        logic                           error;
        isa_pkg::id_t                   id;
    } snp_mon_resp_t;

    typedef struct packed {
        isa_pkg::id_t                   id;
        rpf_ci_pkg::acaddr_t            addr;
        ace_pkg::acsnoop_t              snoop;
    } snp_usr_req_t;

    typedef struct packed {
        isa_pkg::id_t                   id;
        ace_pkg::crresp_t               crresp; 
        rpf_pkg::cache_line_t           cache_line;
    } snp_usr_resp_t;

endpackage

`endif
