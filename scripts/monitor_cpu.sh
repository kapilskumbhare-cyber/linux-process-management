#!/bin/bash
# monitor_cpu.sh
# Lists the top 10 CPU-consuming processes on the system.
# Useful for quickly identifying runaway or high-load processes.
 
echo "============================================"
echo "  TOP 10 CPU-CONSUMING PROCESSES"
echo "  Timestamp: $(date)"
echo "============================================"
echo ""
 
ps -eo pid,ppid,user,cmd,%mem,%cpu --sort=-%cpu | head -11
 
echo ""
echo "--------------------------------------------"
echo "  System Load Average:"
uptime
echo "============================================"
 
