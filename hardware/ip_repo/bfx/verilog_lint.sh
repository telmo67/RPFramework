#!/usr/bin/env nix-shell
#!nix-shell --pure -p verilator -i bash

DIR=`dirname $0`

INC="-I${DIR}/include"
INC="${INC} -I${DIR}/include/ace"
INC="${INC} -I${DIR}/include/axi"
INC="${INC} -I${DIR}/include/register_file"
INC="${INC} -I${DIR}/include/misc"
INC="${INC} -I${DIR}/packages"
INC="${INC} -I${DIR}/packages/3rd_party"
INC="${INC} -I${DIR}/packages/bfx"
INC="${INC} -I${DIR}/interfaces"
INC="${INC} -I${DIR}/interfaces/3rd_party"
INC="${INC} -I${DIR}/rtl"
INC="${INC} -I${DIR}/3rd_party"
INC="${INC} -I${DIR}/3rd_party/rggen-sv-rtl"
INC="${INC} -I${DIR}/3rd_party/pupl/common_cells/src"
INC="${INC} -I${DIR}/3rd_party/pupl/common_cells/include/common_cells"
INC="${INC} -I${DIR}/rtl/bfx_coherent_interface"
INC="${INC} -I${DIR}/rtl/bfx_coherent_interface/ace_read_unit"
INC="${INC} -I${DIR}/rtl/bfx_coherent_interface/ace_write_unit"
INC="${INC} -I${DIR}/rtl/bfx_coherent_interface/snoop_unit"
INC="${INC} -I${DIR}/rtl/bfx_controller"
INC="${INC} -I${DIR}/rtl/bfx_controller/fetch_n_burn"
INC="${INC} -I${DIR}/rtl/bfx_controller/fetch_n_execute"
INC="${INC} -I${DIR}/rtl/bfx_memory_interface"
INC="${INC} -I${DIR}/rtl/bfx_memory_interface/read_unit"
INC="${INC} -I${DIR}/rtl/bfx_memory_interface/write_unit"
INC="${INC} -I${DIR}/rtl/bfx_register_file"
INC="${INC} -I${DIR}/rtl/bfx_snoop_handler"
INC="${INC} -I${DIR}/rtl/bfx_interface_wrappers"
INC="${INC} -I${DIR}/rtl/bfx_if_arbiters/"
INC="${INC} -I${DIR}/rtl/bfx_if_arbiters/ci_arbiter"

if [ "$1" == "sim" ]; then
    INC="${INC} -I${DIR}/sim"
    INC="${INC} -I${DIR}/sim/ips/design_1_axi_vip_0_0/sim"
    INC="${INC} -I${DIR}/sim/ips/design_1_axi_vip_1_0/sim"
    INC="${INC} -I${DIR}/sim/ips/design_1_axi_vip_2_0/sim"
    INC="${INC} -I${DIR}/sim/3rd_party/xilinx_vip/hdl"
    INC="${INC} -I${DIR}/sim/3rd_party/xilinx_vip/include"
    TOP_MODULE=${DIR}/sim/bfx_tb.sv
    FLAGS="--lint-only -Wall -Wno-fatal -Wno-UNUSEDPARAM --Wno-GENUNNAMED --Wno-TIMESCALEMOD ${INC}"
else
    TOP_MODULE=${DIR}/rtl/bfx.sv
    # See .verilator_config.vlt for more lint_offs 
    FLAGS="--lint-only -Wall -Wno-fatal -Wno-UNUSEDPARAM --Wno-GENUNNAMED --Wno-TIMESCALEMOD ${INC}"
fi

verilator ${FLAGS} .verilator_config.vlt ${TOP_MODULE}
