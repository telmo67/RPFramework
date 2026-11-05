#!/bin/bash

USER=/home/telmo
ROOTDIR=${USER}/Documents/Thesis/bfx/dfpga-tool-v2
IMPL=${ROOTDIR}/hardware/bfx/bfx/bfx.runs/impl_1
BIT=${IMPL}/design_1_wrapper.bit
LTX=${IMPL}/design_1_wrapper.ltx

LOCALDIR=../../software/artifacts/bitstreams

cp ${BIT} ${LOCALDIR}/bfx.bit 
cp ${LTX} ${LOCALDIR}/bfx.ltx