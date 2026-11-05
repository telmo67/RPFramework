
module snoop_handler_dvm #(
    parameter type ci_ac_req_t = logic,
    parameter type ci_read_req_t = logic,
    parameter type ci_read_resp_t = logic,
    parameter type ci_cr_resp_t = logic
) ( 
    input  logic            clk_i,
    input  logic            rst_ni,
    
    // Input Channel - DVM Request
    output logic            dvm_req_ready_o,
    input  logic            dvm_req_valid_i,
    input  ci_ac_req_t      dvm_req_i,
    // Input Channel - DVM Resp
    input  logic            dvm_resp_ready_i,
    output logic            dvm_resp_valid_o,

    // Output Channel - Read Request
    input  logic            read_req_ready_i,
    output logic            read_req_valid_o,
    output ci_read_req_t    read_req_o,
    // Input Channel - Read Response
    output logic            read_resp_ready_o,
    input  logic            read_resp_valid_i,
    input  ci_read_resp_t   read_resp_i,

    // Output - CR Channel  
    input  logic            cr_resp_ready_i,
    output logic            cr_resp_valid_o,
    output ci_cr_resp_t     cr_resp_o

    // debug signals
    //output logic [3:0]      state_o
);

    typedef enum logic [3:0] {
        IDLE,
        DVM_OP_MP,
        DVM_OP_LAST,
        SYNC_MP,
        SYNC_LAST,
        DVM_COMPLETE_REQ,
        DVM_COMPLETE_RESP,
        DVM_RESP
    } state_t;

    state_t state_n, state_q;
    logic dvm_operation_last_condition;
    logic dvm_operation_multi_condition;
    logic dvm_sync_last_condition;
    logic dvm_sync_multi_condition;

    //assign state_o = state_q;

    // stage logic
    always_comb begin
        // Default Values
        dvm_req_ready_o     = '0;
        dvm_resp_valid_o    = '0;
        read_req_valid_o    = '0;
        read_resp_ready_o   = '0;
        cr_resp_valid_o     = '0;
        
        read_req_o  = '0;
        cr_resp_o   = '0;


        unique case (state_q)
        IDLE: begin
            dvm_req_ready_o = 1'b1;
        end
        DVM_OP_MP: begin
            cr_resp_o.crresp = 5'b00000;
            cr_resp_valid_o = 1'b1;
        end
        DVM_OP_LAST: begin
            cr_resp_o.crresp = 5'b00000;
            cr_resp_valid_o = 1'b1;
        end
        SYNC_MP: begin
            cr_resp_o.crresp = 5'b00000;
            cr_resp_valid_o = 1'b1;
        end
        SYNC_LAST: begin
            cr_resp_o.crresp = 5'b00000;
            cr_resp_valid_o = 1'b1;
        end
        DVM_COMPLETE_REQ: begin
            // This configuration follows the restrictions on AMBA ACE spec, pag 301
            read_req_o.arid     = '0;
            read_req_o.araddr   = '0;
            read_req_o.arlen    = '0;
            read_req_o.arsize   = 3'b100; //Size of each burst is 16B    
            read_req_o.arcache  = 4'b0010;
            read_req_o.arprot   = 3'b011; // [2] Instruction access, [1] Non-secure access, [0] Privileged   
            read_req_o.arbar    = '0;
            read_req_o.ardomain = 2'b10; // Outer Shareable
            read_req_o.arsnoop  = ace_pkg::DVMCOMPLETE;
            
            read_req_valid_o = 1'b1;
        end
        DVM_COMPLETE_RESP: begin
            read_resp_ready_o = 1'b1;
        end
        DVM_RESP: begin
            dvm_resp_valid_o = 1'b1;
        end
        default: ;
        endcase
    end

    // For more information on the DVM operation condition, refer to AMBA 5 ACE 
    // Protocol Specification, more in specific Section C12.7 
    // acaddr[15]: Completion bit
    // acaddr[14:12]: Message Type
    // acaddr[0]: single or double transation
    //            - There can be one or two transactions per message, the Addr 
    //              field in the first request indicates if another transaction
    //              is required. (AMBA ® AXI Protocol Specification, pag 230)
    //             - DVM messages that do not include an address are sent using
    //              one transaction.
    //             - DVM messages that include an address are sent using two 
    //              transactions.

    localparam logic [2:0] SYNC  = 3'b100;

    assign dvm_operation_multi_condition  = (dvm_req_i.acaddr[15]    != 1'b1 ) && 
                                            (dvm_req_i.acaddr[14:12] != SYNC ) && 
                                            (dvm_req_i.acaddr[0]     == 1    );

    assign dvm_operation_last_condition   = (dvm_req_i.acaddr[15]    != 1'b1 ) && 
                                            (dvm_req_i.acaddr[14:12] != SYNC ) && 
                                            (dvm_req_i.acaddr[0]     == 0    );

    assign dvm_sync_multi_condition       = (dvm_req_i.acaddr[15]    == 1'b1 ) && 
                                            (dvm_req_i.acaddr[14:12] == SYNC ) && 
                                            (dvm_req_i.acaddr[0]     == 1    );

    assign dvm_sync_last_condition        = (dvm_req_i.acaddr[15]    == 1'b1 ) && 
                                            (dvm_req_i.acaddr[14:12] == SYNC ) && 
                                            (dvm_req_i.acaddr[0]     == 0    );

    // Next stage logic
    always_comb begin
        state_n = state_q;

        unique case (state_q)
        IDLE: begin
            if (dvm_req_valid_i && dvm_operation_multi_condition)     state_n = DVM_OP_MP;
            else if (dvm_req_valid_i && dvm_operation_last_condition) state_n = DVM_OP_LAST;
            else if (dvm_req_valid_i && dvm_sync_multi_condition)     state_n = SYNC_MP;
            else if (dvm_req_valid_i && dvm_sync_last_condition)      state_n = SYNC_LAST;
            else state_n = state_q;
        end
        DVM_OP_MP: begin
            if (cr_resp_ready_i) state_n = DVM_RESP;
            else state_n = state_q;
        end
        DVM_OP_LAST: begin
            if (cr_resp_ready_i) state_n = DVM_RESP;
            else state_n = state_q;
        end
        SYNC_MP: begin
            if (cr_resp_ready_i) state_n = DVM_RESP;
            else state_n = state_q;
        end
        SYNC_LAST: begin
            if (cr_resp_ready_i) state_n = DVM_COMPLETE_REQ;
            else state_n = state_q;
        end
        DVM_COMPLETE_REQ: begin
            if (read_req_ready_i) state_n = DVM_COMPLETE_RESP;
            else state_n = state_q;
        end
        DVM_COMPLETE_RESP: begin
            if (read_resp_valid_i) state_n = DVM_RESP;
            else state_n = state_q;
        end
        DVM_RESP: begin
            if (dvm_resp_ready_i) state_n = IDLE;
            else state_n = state_q;
        end
        default: begin
            state_n = IDLE;
        end
        endcase
    end

    // Sequential process
    always_ff @(posedge clk_i or negedge rst_ni) begin
        if (!rst_ni) begin
        state_q     <= IDLE;
        end else begin
        state_q     <= state_n;
        end
    end


  
endmodule
