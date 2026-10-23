#!/bin/bash
AS=$(realpath "../../")/build_toolchain/bin/aarch64-buildroot-linux-gnu-as
CC=$(realpath "../../")/build_toolchain/bin/aarch64-buildroot-linux-gnu-gcc
OBJUMP=$(realpath "../../")/build_toolchain/bin/aarch64-buildroot-linux-gnu-objdump

################################################################################
# Generate the random salts for the vetted code
################################################################################
# File name to output
OUTPUT_FILE="salt.h"

# Header template
cat << EOF > $OUTPUT_FILE
// This is an auto-generated file. Do not modify it manually.
#ifndef SALT_H
#define SALT_H

#define COMPILE_TIME_SALT_WORD0 0x$(openssl rand -hex 4)
#define COMPILE_TIME_SALT_WORD1 0x$(openssl rand -hex 4)
#define COMPILE_TIME_SALT_WORD2 0x$(openssl rand -hex 4)
#define COMPILE_TIME_SALT_WORD3 0x$(openssl rand -hex 4)

#endif
EOF

echo "Generated random salts."

################################################################################
# Compile the victim program
################################################################################
# TODO: Generate a lib for the vetted thing to link with any program 
$CC -c vetted_memory_accesses.S -o vetted_memory_accesses.o 
$CC -g main.c vetted_code.c vetted_memory_accesses.o -o victim
# $CC -g main.c vetted_code.c -o victim
$OBJUMP -d -z victim > victim_dump.s
