#!/bin/bash

LOGFILE="logs/monitor.log"

echo "=================================="
echo "      System Monitoring Report"
echo "=================================="

echo ""
echo "Date & Time"
date

echo ""
echo "Hostname"
hostname

echo ""
echo "Disk Usage"

df -h /

DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

echo ""
echo "Current Disk Usage : $DISK_USAGE%"

if [ $DISK_USAGE -gt 80 ]
then
    echo "WARNING : Disk Usage Above 80%"
else
    echo "Disk Usage is Normal"
fi

echo ""
echo "Memory Usage"

free -h

MEM_USAGE=$(free | awk '/Mem/ {print int($3/$2*100)}')

echo "Current Memory Usage : $MEM_USAGE%"

if [ $MEM_USAGE -gt 80 ]
then
    echo "WARNING : Memory Usage Above 80%"
else
    echo "Memory Usage is Normal"
fi

echo ""
echo "CPU Usage"

top -bn1 | grep "Cpu"

CPU_IDLE=$(top -bn1 | grep "Cpu" | awk '{print $8}' | cut -d. -f1)

CPU_USAGE=$((100-CPU_IDLE))

echo "Current CPU Usage : $CPU_USAGE%"

if [ $CPU_USAGE -gt 80 ]
then
    echo "WARNING : CPU Usage Above 80%"
else
    echo "CPU Usage is Normal"
fi

echo ""
echo "Top 5 CPU Processes"

ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -6

echo ""
echo "Top 5 Memory Processes"

ps -eo pid,user,%cpu,%mem,comm --sort=-%mem | head -6

echo "--------------------------------" >> $LOGFILE
echo "Date : $(date)" >> $LOGFILE
echo "Disk : $DISK_USAGE%" >> $LOGFILE
echo "Memory : $MEM_USAGE%" >> $LOGFILE
echo "CPU : $CPU_USAGE%" >> $LOGFILE
echo "--------------------------------" >> $LOGFILE


