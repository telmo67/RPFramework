#!/bin/bash

LOG=cristianorodrigues@193.136.12.56
USER=/home/cristianorodrigues
ROOTDIR=${USER}/Documents/0_Projects/startup

# Delete the content of the destination directories
ssh ${LOG} "rm -rf ${ROOTDIR}/ip_repo/*"
ssh ${LOG} "rm -rf ${ROOTDIR}/bfx/*"

# Copy the new content
scp -r ../ip_repo/ ${LOG}:${ROOTDIR}/ip_repo
scp -r ../bfx ${LOG}:${ROOTDIR}