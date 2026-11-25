#!/bin/sh

ROOT_DIR=$(realpath "..")
MIBENCH_DIR=$ROOT_DIR/benchmarks/MiBench

REPETITIONS=100
WARM_UP=10

cd $MIBENCH_DIR/automotive/basicmath
echo "-> mibench/automotive/basicmath-small"
seq $WARM_UP | xargs -Iz ./runme_small.sh

cd $ROOT_DIR
./memprof "en"

cd $MIBENCH_DIR/automotive/basicmath
perf stat --table -r $REPETITIONS ./runme_small.sh

cd $ROOT_DIR
./memprof "dis"