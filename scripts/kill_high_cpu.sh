#!/bin/bash
# kill_high_cpu.sh
# Interactive script to safely terminate a high-CPU process by PID.
# Shows the process details before killing for confirmation.
 
echo "============================================"
echo "  HIGH CPU PROCESS TERMINATOR"
echo "============================================"
echo ""
echo "Current top CPU consumers:"
echo ""
ps -eo pid,user,cmd,%cpu --sort=-%cpu | head -6
echo ""
echo "--------------------------------------------"
 
read -p "Enter PID to terminate: " pid
 
# Validate that input is a number
if ! [[ "$pid" =~ ^[0-9]+$ ]]; then
  echo "ERROR: Invalid PID. Please enter a numeric value."
  exit 1
fi
 
# Check if process exists
if ! ps -p "$pid" > /dev/null 2>&1; then
  echo "ERROR: No process found with PID $pid."
  exit 1
fi
 
# Show process info before killing
echo ""
echo "Process details:"
ps -p "$pid" -o pid,user,cmd,%cpu,%mem
 
echo ""
read -p "Confirm kill PID $pid? (yes/no): " confirm
 
if [ "$confirm" == "yes" ]; then
  # Try graceful termination first
  kill -15 "$pid" 2>/dev/null
  sleep 2
 
  # If still running, force kill
  if ps -p "$pid" > /dev/null 2>&1; then
    echo "Process did not respond to SIGTERM. Sending SIGKILL..."
    kill -9 "$pid"
    echo "Process $pid forcefully terminated."
  else
    echo "Process $pid terminated gracefully."
  fi
else
  echo "Operation cancelled. No process was killed."
fi
 
echo ""
echo "============================================"
