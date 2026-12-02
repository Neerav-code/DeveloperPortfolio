
#!/bin/bash
# Author: Neerav Taneja
# Roll Number: 2601060187
# Purpose: Generate a system information report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="
echo "Name: Neerav Taneja"
echo "Roll Number: 2601060187"
echo "Date: $(date)"
echo

echo "---------- CPU INFORMATION ----------"
echo "CPU Model: $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
echo "CPU Cores: $(lscpu | awk -F: '/Core\(s\) per socket/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
echo

echo "---------- MEMORY INFORMATION ----------"
free -h | awk '/^Mem:/ {print "Total Memory: " $2 "\nUsed Memory: " $3}'
echo

echo "---------- TOP 3 PROCESSES BY CPU ----------"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
echo

echo "=========================================="
echo "Report generated successfully."
echo "=========================================="
