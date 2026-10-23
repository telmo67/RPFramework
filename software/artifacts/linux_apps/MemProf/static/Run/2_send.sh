#!/bin/bash
ssh-keygen -f "/home/${USER}/.ssh/known_hosts" -R "192.168.42.15"

scp -r -O memprof 3_run.sh ../../../rt-bench/vision/benchmarks/disparity/data/vga ../../../rt-bench/IsolBench/latency root@192.168.42.15:
