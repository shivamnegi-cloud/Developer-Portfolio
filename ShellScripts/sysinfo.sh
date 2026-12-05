#!/bin/bash

# Author: Shivam Negi

echo "========================================"
echo "       SYSTEM INFORMATION REPORT"
echo "========================================"
echo "Name: Shivam Negi"
echo "Roll Number: 2601010235"
echo "Date: $(date)"
echo

echo "---------- CPU INFORMATION ----------"
echo "CPU Model:"
lscpu | grep "Model name" | head -1
echo "CPU Cores:"
nproc
echo

echo "---------- MEMORY INFORMATION ----------"
free -h | awk 'NR==1 || NR==2 {print}'
echo

echo "---------- TOP 3 CPU PROCESSES ----------"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4
echo

echo "Report generated successfully."
