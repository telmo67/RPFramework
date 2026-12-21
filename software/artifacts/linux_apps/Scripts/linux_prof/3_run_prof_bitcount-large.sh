#!/bin/sh

ROOT_DIR=$(realpath "..")
MIBENCH_DIR=$ROOT_DIR/benchmarks/MiBench

REPETITIONS=100
WARM_UP=10

cd $MIBENCH_DIR/automotive/bitcount
echo "-> mibench/automotive/bitcount-large"
seq $WARM_UP | xargs -Iz ./runme_large.sh

cd $ROOT_DIR
./memprof "en"

cd $MIBENCH_DIR/automotive/bitcount
perf stat --table -r $REPETITIONS ./runme_large.sh

cd $ROOT_DIR
./memprof "dis"