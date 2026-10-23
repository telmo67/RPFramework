#!/bin/sh

./memprof "en"

if [ "$1" = "dis" ]; then
    cd vga
    ./disparity -p 1 -d 0.5 -t 4 -c 0 -f 99 -m 10M -l 3 -b .
    cd ..
elif [ "$1" = "isol" ]; then
    ./latency -p 1 -d 1 -t 4 -b "-m 4096 -s -i 1"
else
    echo "Usage: ./3_run.sh [dis|isol]"
fi

./memprof "dis"

./memprof "print"
./memprof "save" "${1}_set_data.csv"
