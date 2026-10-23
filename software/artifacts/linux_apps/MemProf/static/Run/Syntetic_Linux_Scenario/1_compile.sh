#!/bin/bash
AS=$(realpath "../../../../")/build_toolchain/bin/aarch64-buildroot-linux-gnu-as
CC=$(realpath "../../../../")/build_toolchain/bin/aarch64-buildroot-linux-gnu-gcc
OBJUMP=$(realpath "../../../../")/build_toolchain/bin/aarch64-buildroot-linux-gnu-objdump

################################################################################
# Compile the program
################################################################################
$CC main.c -o syn_driver