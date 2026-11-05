#!/bin/bash

CLEAR='\e[0m'
RED='\e[1;31m'
GREEN='\e[1;32m'

ROOT_DIR=$(realpath $(dirname $0)/..)

RTL_DIR=$ROOT_DIR/rtl

if [ -d ./out ]
    then 
        echo -e $''${RED}' Deleting out directory... '${CLEAR}'' 
        rm -r out
fi

rggen -c config.yml reg_file.yml -o out 

IP=bfx

cp ./out/register_file.sv ${RTL_DIR}/bfx_register_file
echo -e $''${GREEN}' New register file copied to '$IP' '${CLEAR}''