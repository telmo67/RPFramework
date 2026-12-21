#!/bin/sh

ROOT_DIR=$(realpath "..")
MIBENCH_DIR=$ROOT_DIR/benchmarks/MiBench

REPETITIONS=100
WARM_UP=10

cd $MIBENCH_DIR/automotive/bitcount
echo "-> mibench/automotive/bitcount-small"
seq $WARM_UP | xargs -Iz ./runme_small.sh

cd $ROOT_DIR
./memprof "en"

cd $MIBENCH_DIR/automotive/bitcount
perf stat --table -r $REPETITIONS ./runme_small.sh

cd $ROOT_DIR
./memprof "dis"