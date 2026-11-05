// `timescale 1 ns / 1 ps

`include "xil_common_vip_pkg.sv"
`include "axi_vip_pkg.sv"
`include "design_1_axi_vip_0_0_pkg.sv"
`include "design_1_axi_vip_1_0_pkg.sv"
`include "design_1_axi_vip_2_0_pkg.sv"

import axi_vip_pkg::*;
import design_1_axi_vip_0_0_pkg::*;
import design_1_axi_vip_1_0_pkg::*;
import design_1_axi_vip_2_0_pkg::*;

module bfx_tb #(
    // Paremeters of ACE Interface
    parameter integer C_ACE_ADDR_WIDTH	            = 44,
    parameter integer C_ACE_DATA_WIDTH              = 128,
    parameter integer C_ACE_ACSNOOP_WIDTH           = 4,
    // Parameters of Axi Slave Bus Interface M00_AXI
    parameter integer C_M01_AXI_DECIM_ID_WIDTH      = 6,
    parameter integer C_M01_AXI_DECIM_BURST_LEN     = 4,
    parameter integer C_M01_AXI_DECIM_ADDR_WIDTH    = 40,
    parameter integer C_M01_AXI_DECIM_DATA_WIDTH    = 128,
    parameter integer C_M01_AXI_DECIM_AWUSER_WIDTH  = 0,
    parameter integer C_M01_AXI_DECIM_ARUSER_WIDTH  = 0,
    parameter integer C_M01_AXI_DECIM_WUSER_WIDTH   = 0,
    parameter integer C_M01_AXI_DECIM_RUSER_WIDTH   = 0,
    parameter integer C_M01_AXI_DECIM_BUSER_WIDTH   = 0,
    // Parameters of Axi Slave Bus Interface s01_AXI
	parameter integer C_CONFIG_AXI_DATA_WIDTH	    = 32,
	parameter integer C_CONFIG_AXI_ADDR_WIDTH	    = 9
) ( );

//******************************************************************************
// Register File VIP (<VIP Master> 2 <bfx>)
//******************************************************************************
    logic          [C_CONFIG_AXI_ADDR_WIDTH-1 : 0] m_axi_awaddr;
    logic                                  [2 : 0] m_axi_awprot;
    logic                                          m_axi_awvalid;
    logic                                          m_axi_awready;
    logic          [C_CONFIG_AXI_DATA_WIDTH-1 : 0] m_axi_wdata;
    logic      [(C_CONFIG_AXI_DATA_WIDTH/8)-1 : 0] m_axi_wstrb;
    logic                                          m_axi_wvalid;
    logic                                          m_axi_wready;
    logic                                  [1 : 0] m_axi_bresp;
    logic                                          m_axi_bvalid;
    logic                                          m_axi_bready;
    logic          [C_CONFIG_AXI_ADDR_WIDTH-1 : 0] m_axi_araddr;
    logic                                  [2 : 0] m_axi_arprot;
    logic                                          m_axi_arvalid;
    logic                                          m_axi_arready;
    logic          [C_CONFIG_AXI_DATA_WIDTH-1 : 0] m_axi_rdata;
    logic                                  [1 : 0] m_axi_rresp;
    logic                                          m_axi_rvalid;
    logic                                          m_axi_rready;

    design_1_axi_vip_0_0 i_rf_mst_vip (
        .aclk           (tb_clk),
        .aresetn        (tb_reset),
        .m_axi_awaddr   (m_axi_awaddr),
        .m_axi_awprot   (m_axi_awprot),
        .m_axi_awvalid  (m_axi_awvalid),
        .m_axi_awready  (m_axi_awready),
        .m_axi_wdata    (m_axi_wdata),
        .m_axi_wstrb    (m_axi_wstrb),
        .m_axi_wvalid   (m_axi_wvalid),
        .m_axi_wready   (m_axi_wready),
        .m_axi_bresp    (m_axi_bresp),
        .m_axi_bvalid   (m_axi_bvalid),
        .m_axi_bready   (m_axi_bready),
        .m_axi_araddr   (m_axi_araddr),
        .m_axi_arprot   (m_axi_arprot),
        .m_axi_arvalid  (m_axi_arvalid),
        .m_axi_arready  (m_axi_arready),
        .m_axi_rdata    (m_axi_rdata),
        .m_axi_rresp    (m_axi_rresp),
        .m_axi_rvalid   (m_axi_rvalid),
        .m_axi_rready   (m_axi_rready)
    );
    
//******************************************************************************
// ACE Slave Memory (<bfx> 2 <ace vip>). 
// - Working with ACE but only AXI Channels.
// - This emulates memory accesses from the bfx coherent interface 
//******************************************************************************
    logic     [C_ACE_ADDR_WIDTH-1 : 0] ace_awaddr;
    logic                      [7 : 0] ace_awlen;
    logic                      [2 : 0] ace_awsize;
    logic                      [1 : 0] ace_awburst;
    logic                              ace_awlock;
    logic                      [3 : 0] ace_awcache;
    logic                      [2 : 0] ace_awprot;
    logic                      [3 : 0] ace_awqos;
    logic                              ace_awvalid;
    logic                              ace_awready;
    logic     [C_ACE_DATA_WIDTH-1 : 0] ace_wdata;
    logic   [C_ACE_DATA_WIDTH/8-1 : 0] ace_wstrb;
    logic                              ace_wlast;
    logic                              ace_wvalid;
    logic                              ace_wready;
    logic                      [1 : 0] ace_bresp;
    logic                              ace_bvalid;
    logic                              ace_bready;
    logic     [C_ACE_ADDR_WIDTH-1 : 0] ace_araddr;
    logic                      [7 : 0] ace_arlen;
    logic                      [2 : 0] ace_arsize;
    logic                      [1 : 0] ace_arburst;
    logic                              ace_arlock;
    logic                      [3 : 0] ace_arcache;
    logic                      [2 : 0] ace_arprot;
    logic                      [3 : 0] ace_arqos;
    logic                              ace_arvalid;
    logic                              ace_arready;
    logic     [C_ACE_DATA_WIDTH-1 : 0] ace_rdata;
    logic                      [1 : 0] ace_rresp;
    logic                              ace_rlast;
    logic                              ace_rvalid;
    logic                              ace_rready;

    design_1_axi_vip_2_0 i_ace_slv_vip (
        .aclk           (tb_clk),
        .aresetn        (tb_reset),
        .s_axi_awaddr   (ace_awaddr),
        .s_axi_awlen    (ace_awlen),
        .s_axi_awsize   (ace_awsize),
        .s_axi_awburst  (ace_awburst),
        .s_axi_awlock   (ace_awlock),
        .s_axi_awcache  (ace_awcache),
        .s_axi_awprot   (ace_awprot),
        .s_axi_awqos    (ace_awqos),
        .s_axi_awvalid  (ace_awvalid),
        .s_axi_awready  (ace_awready),
        .s_axi_wdata    (ace_wdata),
        .s_axi_wstrb    (ace_wstrb),
        .s_axi_wlast    (ace_wlast),
        .s_axi_wvalid   (ace_wvalid),
        .s_axi_wready   (ace_wready),
        .s_axi_bresp    (ace_bresp),
        .s_axi_bvalid   (ace_bvalid),
        .s_axi_bready   (ace_bready),
        .s_axi_araddr   (ace_araddr),
        .s_axi_arlen    (ace_arlen),
        .s_axi_arsize   (ace_arsize),
        .s_axi_arburst  (ace_arburst),
        .s_axi_arlock   (ace_arlock),
        .s_axi_arcache  (ace_arcache),
        .s_axi_arprot   (ace_arprot),
        .s_axi_arqos    (ace_arqos),
        .s_axi_arvalid  (ace_arvalid),
        .s_axi_arready  (ace_arready),
        .s_axi_rdata    (ace_rdata),
        .s_axi_rresp    (ace_rresp),
        .s_axi_rlast    (ace_rlast),
        .s_axi_rvalid   (ace_rvalid),
        .s_axi_rready   (ace_rready)
    );

//******************************************************************************
// AXI Slave Memory (<bfx> 2 <ace vip>). 
// - This emulates memory accesses from the bfx memory interface 
//******************************************************************************

    logic     [C_M01_AXI_DECIM_ADDR_WIDTH-1 : 0] s_axi_awaddr;
    logic                                [7 : 0] s_axi_awlen;
    logic                                [2 : 0] s_axi_awsize;
    logic                                [1 : 0] s_axi_awburst;
    logic                                        s_axi_awlock;
    logic                                [3 : 0] s_axi_awcache;
    logic                                [2 : 0] s_axi_awprot;
    logic                                [3 : 0] s_axi_awqos;
    logic                                        s_axi_awvalid;
    logic                                        s_axi_awready;
    logic     [C_M01_AXI_DECIM_DATA_WIDTH-1 : 0] s_axi_wdata;
    logic   [C_M01_AXI_DECIM_DATA_WIDTH/8-1 : 0] s_axi_wstrb;
    logic                                        s_axi_wlast;
    logic                                        s_axi_wvalid;
    logic                                        s_axi_wready;
    logic                                [1 : 0] s_axi_bresp;
    logic                                        s_axi_bvalid;
    logic                                        s_axi_bready;
    logic     [C_M01_AXI_DECIM_ADDR_WIDTH-1 : 0] s_axi_araddr;
    logic                                [7 : 0] s_axi_arlen;
    logic                                [2 : 0] s_axi_arsize;
    logic                                [1 : 0] s_axi_arburst;
    logic                                        s_axi_arlock;
    logic                                [3 : 0] s_axi_arcache;
    logic                                [2 : 0] s_axi_arprot;
    logic                                [3 : 0] s_axi_arqos;
    logic                                        s_axi_arvalid;
    logic                                        s_axi_arready;
    logic     [C_M01_AXI_DECIM_DATA_WIDTH-1 : 0] s_axi_rdata;
    logic                                [1 : 0] s_axi_rresp;
    logic                                        s_axi_rlast;
    logic                                        s_axi_rvalid;
    logic                                        s_axi_rready;

    design_1_axi_vip_1_0  i_axi_slv_vip (
        .aclk           (tb_clk),
        .aresetn        (tb_reset),
        .s_axi_awaddr   (s_axi_awaddr),
        .s_axi_awlen    (s_axi_awlen),
        .s_axi_awsize   (s_axi_awsize),
        .s_axi_awburst  (s_axi_awburst),
        .s_axi_awlock   (s_axi_awlock),
        .s_axi_awcache  (s_axi_awcache),
        .s_axi_awprot   (s_axi_awprot),
        .s_axi_awqos    (s_axi_awqos),
        .s_axi_awvalid  (s_axi_awvalid),
        .s_axi_awready  (s_axi_awready),
        .s_axi_wdata    (s_axi_wdata),
        .s_axi_wstrb    (s_axi_wstrb),
        .s_axi_wlast    (s_axi_wlast),
        .s_axi_wvalid   (s_axi_wvalid),
        .s_axi_wready   (s_axi_wready),
        .s_axi_bresp    (s_axi_bresp),
        .s_axi_bvalid   (s_axi_bvalid),
        .s_axi_bready   (s_axi_bready),
        .s_axi_araddr   (s_axi_araddr),
        .s_axi_arlen    (s_axi_arlen),
        .s_axi_arsize   (s_axi_arsize),
        .s_axi_arburst  (s_axi_arburst),
        .s_axi_arlock   (s_axi_arlock),
        .s_axi_arcache  (s_axi_arcache),
        .s_axi_arprot   (s_axi_arprot),
        .s_axi_arqos    (s_axi_arqos),
        .s_axi_arvalid  (s_axi_arvalid),
        .s_axi_arready  (s_axi_arready),
        .s_axi_rdata    (s_axi_rdata),
        .s_axi_rresp    (s_axi_rresp),
        .s_axi_rlast    (s_axi_rlast),
        .s_axi_rvalid   (s_axi_rvalid),
        .s_axi_rready   (s_axi_rready)
    );

//******************************************************************************
// DUT
//******************************************************************************
    bfx #(
        .C_ACE_ADDR_WIDTH            (C_ACE_ADDR_WIDTH),
        .C_ACE_DATA_WIDTH            (C_ACE_DATA_WIDTH),
        .C_ACE_ACSNOOP_WIDTH         (C_ACE_ACSNOOP_WIDTH),
        .C_M01_AXI_DECIM_ID_WIDTH    (C_M01_AXI_DECIM_ID_WIDTH),
        .C_M01_AXI_DECIM_BURST_LEN   (C_M01_AXI_DECIM_BURST_LEN),
        .C_M01_AXI_DECIM_ADDR_WIDTH  (C_M01_AXI_DECIM_ADDR_WIDTH),
        .C_M01_AXI_DECIM_DATA_WIDTH  (C_M01_AXI_DECIM_DATA_WIDTH),
        .C_M01_AXI_DECIM_AWUSER_WIDTH(C_M01_AXI_DECIM_AWUSER_WIDTH),
        .C_M01_AXI_DECIM_ARUSER_WIDTH(C_M01_AXI_DECIM_ARUSER_WIDTH),
        .C_M01_AXI_DECIM_WUSER_WIDTH (C_M01_AXI_DECIM_WUSER_WIDTH),
        .C_M01_AXI_DECIM_RUSER_WIDTH (C_M01_AXI_DECIM_RUSER_WIDTH),
        .C_M01_AXI_DECIM_BUSER_WIDTH (C_M01_AXI_DECIM_BUSER_WIDTH),
        .C_CONFIG_AXI_DATA_WIDTH     (C_CONFIG_AXI_DATA_WIDTH),
        .C_CONFIG_AXI_ADDR_WIDTH     (C_CONFIG_AXI_ADDR_WIDTH)
    ) i_bfx ( 
        .clk_i          ( tb_clk    ),
        .rst_ni         ( tb_reset  ),
        // ACE
        .ace_acaddr     ('0),
        .ace_acprot     ('0),
        // .ace_acready    ('0),
        .ace_acsnoop    ('0),
        .ace_acvalid    ('0),
        .ace_crready    ('0),
        // .ace_crresp     ('0),
        // .ace_crvalid    ('0),
        // .ace_cddata     ('0),
        // .ace_cdlast     ('0),
        // .ace_cdready    ('0),
        // .ace_cdvalid    ('0),
        .ace_araddr     (ace_araddr),
        .ace_arbar      (),
        .ace_arburst    (ace_arburst),
        .ace_arcache    (ace_arcache),
        .ace_ardomain   (),
        .ace_arid       (),
        .ace_arlen      (ace_arlen),
        .ace_arlock     (ace_arlock),
        .ace_arprot     (ace_arprot),
        .ace_arqos      (ace_arqos),
        .ace_arready    (ace_arready),
        .ace_arregion   (),
        .ace_arsize     (ace_arsize),
        .ace_arsnoop    (),
        .ace_aruser     (),
        .ace_arvalid    (ace_arvalid),
        .ace_awaddr     (ace_awaddr),
        .ace_awbar      (),
        .ace_awburst    (ace_awburst),
        .ace_awcache    (ace_awcache),
        .ace_awdomain   (),
        .ace_awid       (),
        .ace_awlen      (ace_awlen),
        .ace_awlock     (ace_awlock),
        .ace_awprot     (ace_awprot),
        .ace_awqos      (ace_awqos),
        .ace_awready    (ace_awready),
        .ace_awregion   (),
        .ace_awsize     (ace_awsize),
        .ace_awsnoop    (),
        .ace_awuser     (),
        .ace_awvalid    (ace_awvalid),
        .ace_bid        (),
        .ace_bready     (ace_bready),
        .ace_bresp      (ace_bresp),
        .ace_buser      (),
        .ace_bvalid     (ace_bvalid),
        .ace_rack       (),
        .ace_rdata      (ace_rdata),
        .ace_rid        (),
        .ace_rlast      (ace_rlast),
        .ace_rready     (ace_rready),
        .ace_rresp      (ace_rresp),
        .ace_ruser      (),
        .ace_rvalid     (ace_rvalid),
        .ace_wack       (),
        .ace_wdata      (ace_wdata),
        .ace_wid        (),
        .ace_wlast      (ace_wlast),
        .ace_wready     (ace_wready),
        .ace_wstrb      (ace_wstrb),
        .ace_wuser      (),
        .ace_wvalid     (ace_wvalid),
        // Ports of Axi Master Bus Interface M01_AXI_DECIM
        .m01_axi_decim_awid     (),
        .m01_axi_decim_awaddr   (s_axi_awaddr),
        .m01_axi_decim_awlen    (s_axi_awlen),
        .m01_axi_decim_awsize   (s_axi_awsize),
        .m01_axi_decim_awburst  (s_axi_awburst),
        .m01_axi_decim_awlock   (s_axi_awlock),
        .m01_axi_decim_awcache  (s_axi_awcache),
        .m01_axi_decim_awprot   (s_axi_awprot),
        .m01_axi_decim_awqos    (s_axi_awqos),
        .m01_axi_decim_awuser   (),
        .m01_axi_decim_awvalid  (s_axi_awvalid),
        .m01_axi_decim_awready  (s_axi_awready),
        .m01_axi_decim_wdata    (s_axi_wdata),
        .m01_axi_decim_wstrb    (s_axi_wstrb),
        .m01_axi_decim_wlast    (s_axi_wlast),
        .m01_axi_decim_wuser    (),
        .m01_axi_decim_wvalid   (s_axi_wvalid),
        .m01_axi_decim_wready   (s_axi_wready),
        .m01_axi_decim_bid      (),
        .m01_axi_decim_bresp    (s_axi_bresp),
        .m01_axi_decim_buser    (),
        .m01_axi_decim_bvalid   (s_axi_bvalid),
        .m01_axi_decim_bready   (s_axi_bready),
        .m01_axi_decim_arid     (),
        .m01_axi_decim_araddr   (s_axi_araddr),
        .m01_axi_decim_arlen    (s_axi_arlen),
        .m01_axi_decim_arsize   (s_axi_arsize),
        .m01_axi_decim_arburst  (s_axi_arburst),
        .m01_axi_decim_arlock   (s_axi_arlock),
        .m01_axi_decim_arcache  (s_axi_arcache),
        .m01_axi_decim_arprot   (s_axi_arprot),
        .m01_axi_decim_arqos    (s_axi_arqos),
        .m01_axi_decim_aruser   (),
        .m01_axi_decim_arvalid  (s_axi_arvalid),
        .m01_axi_decim_arready  (s_axi_arready),
        .m01_axi_decim_rid      (),
        .m01_axi_decim_rdata    (s_axi_rdata),
        .m01_axi_decim_rresp    (s_axi_rresp),
        .m01_axi_decim_rlast    (s_axi_rlast),
        .m01_axi_decim_ruser    (),
        .m01_axi_decim_rvalid   (s_axi_rvalid),
        .m01_axi_decim_rready   (s_axi_rready),

        // Ports of Axi Slave Bus Interface s01_AXI
        .config_axi_awaddr     (m_axi_awaddr),
        .config_axi_awprot     (m_axi_awprot),
        .config_axi_awvalid    (m_axi_awvalid),
        .config_axi_awready    (m_axi_awready),
        .config_axi_wdata      (m_axi_wdata),
        .config_axi_wstrb      (m_axi_wstrb),
        .config_axi_wvalid     (m_axi_wvalid),
        .config_axi_wready     (m_axi_wready),
        .config_axi_bresp      (m_axi_bresp),
        .config_axi_bvalid     (m_axi_bvalid),
        .config_axi_bready     (m_axi_bready),
        .config_axi_araddr     (m_axi_araddr),
        .config_axi_arprot     (m_axi_arprot),
        .config_axi_arvalid    (m_axi_arvalid),
        .config_axi_arready    (m_axi_arready),
        .config_axi_rdata      (m_axi_rdata),
        .config_axi_rresp      (m_axi_rresp),
        .config_axi_rvalid     (m_axi_rvalid),
        .config_axi_rready     (m_axi_rready)
    );

    xil_axi_uint    verbosity = XIL_AXI_VERBOSITY_NONE;
    design_1_axi_vip_0_0_mst_t      rf_mst;
    design_1_axi_vip_1_0_slv_mem_t  ace_slv;
    design_1_axi_vip_2_0_slv_mem_t  axi_slv;
    xil_axi_prot_t  prot = 0;
    xil_axi_resp_t  resp;
    bit [31:0] reg_ctrl;
    bit tb_clk;
    bit tb_reset;

    always #1 tb_clk <= ~tb_clk;

    initial begin
        tb_reset <= 1'b1;
        // acsnoop <= 0;
        repeat (16) @(negedge tb_clk);
        tb_reset <= 1'b0;
    end

    // Main process
    initial begin

        $timeformat (-12, 1, "ps", 1);
        $display("Start Simulation");
        // new agents
        // NOTE: Only the master agent is working. The slave agents are giving errors
        // if we need to have a CLI-based simulation environment, we can change the
        // slave agents per BRAMS, it will have the same effect.
        rf_mst  = new("Register File IP", i_rf_mst_vip.inst.IF);
        ace_slv = new("ACE Slave IP", i_ace_slv_vip.inst.IF);
        axi_slv = new("AXI Slave IP", i_axi_slv_vip.inst.IF);
        // Set tags for easier debug
        rf_mst.set_agent_tag("RF VIP"); 
        ace_slv.set_agent_tag("ACE VIP");
        axi_slv.set_agent_tag("AXI VIP");
        // // Set verbosity
        rf_mst.set_verbosity(verbosity); 
        ace_slv.set_verbosity(verbosity);
        axi_slv.set_verbosity(verbosity);
        // start the agents
        rf_mst.start_master();
        // ace_slv.start_slave();
        // axi_slv.start_slave();
        // ace_slv.mem_model.set_memory_fill_policy(XIL_AXI_MEMORY_FILL_RANDOM);  
        // axi_slv.mem_model.set_memory_fill_policy(XIL_AXI_MEMORY_FILL_RANDOM);  

        test(); 

        $display("End");
        $finish;
        end 

    task test();                        
        reg_ctrl = 32'h0000ffff;

        $display("1");
        // Start Pattern Size
        rf_mst.AXI4LITE_WRITE_BURST(32'h80010000,prot,reg_ctrl,resp);
        $display("2");
        
        #200ns;
    
    endtask :test


endmodule
