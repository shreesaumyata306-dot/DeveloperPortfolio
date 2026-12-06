#!/bin/bash

# Author: Saumyata Shree

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="

echo "Name: Saumyata Shree"
echo "Roll Number: 2601730370"
echo "Date: $(date)"

echo
echo "---------- CPU INFORMATION ----------"
lscpu | grep -E 'Model name|^CPU\(s\):'

echo
echo "---------- MEMORY INFORMATION ----------"
free -h | awk 'NR==2 {printf "Total Memory: %s\nUsed Memory: %s\n", $2, $3}'

echo
echo "---------- TOP 3 CPU PROCESSES ----------"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo
echo "Report generated successfully."
