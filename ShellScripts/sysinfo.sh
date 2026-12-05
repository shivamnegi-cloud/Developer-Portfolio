#!/bin/bash

# Author: Shivam Negi
# Roll Number: 2601010235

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

echo "Physical CPU Cores:"
lscpu -p=CORE,SOCKET | grep -v '^#' | sort -u | wc -l

echo "Logical CPUs:"
nproc
echo

echo "---------- MEMORY INFORMATION ----------"
free -h
echo

echo "---------- TOP 3 CPU PROCESSES ----------"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4
echo

echo "Report generated successfully."
