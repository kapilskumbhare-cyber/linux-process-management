Linux Process Management (Real-World Troubleshooting)

Simulated production scenario: Diagnosing and resolving high CPU usage causing system unresponsiveness.


Problem
A Linux server became slow and unresponsive. SSH sessions were lagging. Services were degraded. The goal was to identify the culprit process, investigate its behavior, and restore normal system performance without a reboot.

Investigation
bash# Step 1: Get a real-time overview of CPU usage
top

# Step 2: Sort all processes by CPU consumption
ps aux --sort=-%cpu | head -20

# Step 3: Identify the exact process and its parent
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -10

# Step 4: Check if it's a zombie
ps aux | awk '$8=="Z"'
Key observation: top revealed a process holding 95% CPU continuously for over 10 minutes — a clear sign of a runaway or stuck process, not normal load.

Solution
bash# Get the PID of the offending process
ps aux | grep <process-name>

# Terminate it forcefully
kill -9 <PID>

# OR reduce its priority without killing (graceful approach)
renice +10 -p <PID>

# Verify it's gone
ps aux | grep <PID>
After termination, CPU dropped back to normal within seconds. System responsiveness was restored.

Commands Used
CommandPurposetopLive system monitor (CPU, memory, processes)ps auxSnapshot of all running processesps -eo pid,ppid,cmd,%cpu,%memCustom process listingkill -9 <PID>Force-kill a process by IDrenice +10 -p <PID>Lower process scheduling priorityhtopInteractive process viewerjobsList background jobs in current shellbg / fgMove jobs to background or foreground&Run a command in the background

Real Scenario
During a routine check, I noticed the system was unresponsive. Running top showed a process consuming 95% CPU continuously — a Python script that had entered an infinite loop due to a missing exit condition.
Rather than rebooting, I used ps aux to confirm the PID, then terminated it with kill -9. The system recovered immediately. I then investigated the script's logic, added a loop timeout, and tested it safely using renice before deploying again.
This experience showed me how critical it is to investigate before acting — a hard kill is sometimes necessary, but understanding why a process went rogue is what prevents it from happening again.

Learning

kill -9 is a last resort. Try kill -15 (SIGTERM) first to allow graceful shutdown.
renice is powerful for performance management without stopping a service.
top in batch mode (top -b -n1) can be scripted to capture snapshots.
Zombie processes can't be killed directly — you must kill the parent process.
Always verify after termination using ps aux | grep <PID>.


Scripts
ScriptDescriptionscripts/monitor_cpu.shLists top 10 CPU-consuming processesscripts/kill_high_cpu.shInteractive script to terminate a process by PID

Folder Structure
linux-process-management/
├── README.md
├── scripts/
│   ├── monitor_cpu.sh
│   ├── kill_high_cpu.sh
├── scenarios/
│   ├── high_cpu_issue.md
│   └── zombie_process.md
└── outputs/
    └── top_output.txt
