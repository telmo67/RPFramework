 `ifndef ACE_PKG
 `define ACE_PKG

`include "typedef.svh"
// `include "axi/typedef.svh"

package ace_pkg;

  // ACE specific signals
  typedef logic [3:0] arsnoop_t;
  typedef logic [2:0] awsnoop_t;
  typedef logic [3:0] acsnoop_t;
  typedef logic [2:0] acprot_t;
  typedef logic [4:0] crresp_t;
  typedef logic [1:0] bar_t;
  typedef logic [1:0] domain_t;
  typedef logic [3:0] rresp_t;

  // ARSNOOP Types
  localparam arsnoop_t READONCE            = 4'b0000;
  localparam arsnoop_t READSHARED          = 4'b0001;
  localparam arsnoop_t READCLEAN           = 4'b0010;
  localparam arsnoop_t READNOTSHAREDDIRTY  = 4'b0011;
  localparam arsnoop_t READUNIQUE          = 4'b0111;
  localparam arsnoop_t CLEANUNIQUE         = 4'b1011;
  localparam arsnoop_t MAKEUNIQUE          = 4'b1100;
  localparam arsnoop_t CLEANSHARED         = 4'b1000;
  localparam arsnoop_t CLEANINVALID        = 4'b1001;
  localparam arsnoop_t MAKEINVALIDE        = 4'b1101;
  localparam arsnoop_t DVMCOMPLETE         = 4'b1110;
  localparam arsnoop_t DVMMESSAGE          = 4'b1111;

  // AWSNOOP Types
  

  // AxDOMAIN Types
  localparam domain_t  NONSHAREABLE        = 2'b00;
  localparam domain_t  INNERSHAREABLE      = 2'b01;
  localparam domain_t  OUTERSHAREABLE      = 2'b10;
  localparam domain_t  SYSTEM              = 2'b11; 

endpackage

`endif
