#!/bin/bash
ROOT="$(realpath "$(dirname "$0")")"

TOOLS="${ROOT}/tools"
TOOLS_DIR="$(realpath "${TOOLS}")"

RESULTS="${ROOT}/results"
RESULTS_DIR="$(realpath "${RESULTS}")"

LOG_DIR=${ROOT}/logs
RAW_TRACE=${LOG_DIR}/samples.txt

# Static Configuration Values
CLEAN=false
MATRIX=false
CAPACITY=false

#-------------------------------------------------------------------------------
# Parse arguments
#-------------------------------------------------------------------------------
set -e

while [[ $# -gt 0 ]]; do
    case "$1" in
        -c|--clean)
            CLEAN=true
            shift
            ;;
        -h|--help)
            echo "Usage: $0 [-c|--clean] [-i|--input <trace_file>] [-m|--matrix] [-ca|--capacity]"
            exit 0
            ;;
		-m|--matrix)
            MATRIX=true
            shift 
            ;;
        -ca|--capacity)
            CAPACITY=true
            shift
            ;;
		-i|--input)
            RAW_TRACE="$(realpath "$2")"
            if [[ -z "$RAW_TRACE" ]]; then
				echo "Error: -i|--input requires a trace file."
				exit 1
            fi
            shift 2
            ;;
        *)
            echo "Unknown argument: $1"
            echo "Usage: $0 [-c|--clean] [-i|--input <trace_file>] [-m|--matrix] [-ca|--capacity]"
            exit 1
            ;;
    esac
done


if [ "$CLEAN" = true ]; then
	echo "Cleaning up logs and results..."
	rm -rf "${RESULTS_DIR}"/*
	echo "Cleanup completed."
	exit 0
fi

#-------------------------------------------------------------------------------
# Measure channel capacity & generate channel matrix
#-------------------------------------------------------------------------------
# -cp ->  measure channel capacity
# -di -> samples are discrete
# -v 0 -> verbosity (0 to 5)
LEAKIEST="${TOOLS_DIR}/3rd-party/leakiest-1.4.9.jar"

if $CAPACITY; then   
	echo "Measuring channel with contention"
	java -jar "${LEAKIEST}" -mi -co -v 0 \
		${RAW_TRACE} \
		> ${RESULTS_DIR}/capacity.txt

	cat ${RESULTS_DIR}/capacity.txt
	echo " "
fi

if $MATRIX; then   
	echo "Print Matrix"
	java -jar "${LEAKIEST}" -di -v 0 -p \
		${RAW_TRACE} \
		> ${RESULTS_DIR}/ch_matrix.txt

	# Keep only matrix lines (all contain '|'); strip header/footer text
	grep '|' "${RESULTS_DIR}/ch_matrix.txt" > "${RESULTS_DIR}/ch_matrix_tmp.txt" \
		&& mv "${RESULTS_DIR}/ch_matrix_tmp.txt" "${RESULTS_DIR}/ch_matrix.txt"
fi

#-------------------------------------------------------------------------------
#  Draw heatmap
#-------------------------------------------------------------------------------
if $MATRIX; then   
	python3 ${TOOLS_DIR}/heatmap.py ch_matrix -i ${RESULTS_DIR}/ch_matrix.txt -o ${RESULTS_DIR}/test.png
fi