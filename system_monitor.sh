#!/bin/bash

LOGFILE="logs/monitor.log"

echo "==========================================="
echo "        System Monitoring Report"
echo "==========================================="

echo ""
echo "Date & Time:"
date

echo ""
echo "Hostname:"
hostname

#############################################
# Disk Usage
#############################################

echo ""
echo "Disk Usage:"
df -h /

DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

echo ""
echo "Current Disk Usage: $DISK_USAGE%"

if [ "$DISK_USAGE" -gt 80 ]
then
    echo "WARNING: Disk Usage is above 80%"
else
    echo "Disk Usage is Normal"
fi

#############################################
# CPU Usage
#############################################

echo ""
echo "CPU Usage:"
top -bn1 | grep "Cpu"

CPU_IDLE=$(top -bn1 | grep "Cpu" | awk '{print $8}' | cut -d. -f1)
CPU_USAGE=$((100-CPU_IDLE))

echo ""
echo "Current CPU Usage: $CPU_USAGE%"

if [ "$CPU_USAGE" -gt 80 ]
then
    echo "WARNING: CPU Usage is above 80%"
else
    echo "CPU Usage is Normal"
fi

#############################################
# Memory Usage
#############################################

echo ""
echo "Memory Usage:"
free -h

MEM_USAGE=$(free | awk '/Mem/ {print int($3/$2*100)}')

echo ""
echo "Current Memory Usage: $MEM_USAGE%"

if [ "$MEM_USAGE" -gt 80 ]
then
    echo "WARNING: Memory Usage is above 80%"
else
    echo "Memory Usage is Normal"
fi

#############################################
# Top Processes
#############################################

echo ""
echo "Top 5 CPU Consuming Processes"
ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -6

echo ""
echo "Top 5 Memory Consuming Processes"
ps -eo pid,user,%cpu,%mem,comm --sort=-%mem | head -6

#############################################
# Logging
#############################################

echo "----------------------------------------" >> "$LOGFILE"
echo "Date: $(date)" >> "$LOGFILE"
echo "Disk Usage: $DISK_USAGE%" >> "$LOGFILE"
echo "CPU Usage: $CPU_USAGE%" >> "$LOGFILE"
echo "Memory Usage: $MEM_USAGE%" >> "$LOGFILE"
echo "----------------------------------------" >> "$LOGFILE"

echo ""
echo "Log saved to $LOGFILE"
