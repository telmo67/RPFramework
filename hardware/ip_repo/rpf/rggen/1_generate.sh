#!/bin/bash

set -euo pipefail

CLEAR='\e[0m'
RED='\e[1;31m'
GREEN='\e[1;32m'

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ROOT_DIR=$(realpath "${SCRIPT_DIR}/..")
RTL_DIR="${ROOT_DIR}/rtl"
OUT_DIR="${SCRIPT_DIR}/out"

if [ -d "${OUT_DIR}" ]; then
    echo -e "${RED} Deleting out directory... ${CLEAR}"
    rm -r -- "${OUT_DIR}"
fi

rggen \
    -c "${SCRIPT_DIR}/config.yml" \
    "${SCRIPT_DIR}/reg_file.yml" \
    -o "${OUT_DIR}"

cp \
    "${OUT_DIR}/register_file.sv" \
    "${RTL_DIR}/rpf_register_file/register_file.sv"
echo -e "${GREEN} New register file copied to rpf ${CLEAR}"
