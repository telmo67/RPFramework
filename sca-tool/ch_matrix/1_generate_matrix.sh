#!/usr/bin/env bash
ROOT="$(realpath "$(dirname "$0")")"

TOOLS="${ROOT}/channel_tools"
TOOLS_DIR="$(realpath "${TOOLS}")"

RESULTS=${ROOT}/results
LOGS=${ROOT}/logs

TEST_NAME=NPU
NUMBER_ROWS_X=14
NUMBER_COLUMNS_Y=3000

rm -rf ${RESULTS}/*

# To create the TEST_NAME dir
cp ${LOGS}/npu_process_v1_out_3000.txt ${RESULTS}/${TEST_NAME}.samples

# Call the channel tools to creat the matrix and put it in a .plot file to be used by the gnuplot
${TOOLS_DIR}/channel_matrix ${RESULTS}/${TEST_NAME}.cm < ${RESULTS}/${TEST_NAME}.samples
${TOOLS_DIR}/extract_plot ${RESULTS}/${TEST_NAME}.cm ${NUMBER_ROWS_X} ${NUMBER_COLUMNS_Y} > ${RESULTS}/${TEST_NAME}.plot

#Call gnuplot to create the matix
gnuplot << EOF
	set terminal png size 1500,800
	set output '${RESULTS}/${TEST_NAME}.png'
	set xrange[1:13]
	set yrange[510000:520000]
	plot '${RESULTS}/${TEST_NAME}.plot' with image
EOF

#Show the matrix
#xdg-open ${RESULTS}/${TEST_NAME}/${TEST_NAME}.png
