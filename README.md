# ⚙️ Linux Process Management System

## 📌 Overview
This project demonstrates real-world Linux process monitoring and troubleshooting.

It focuses on identifying high CPU usage, analyzing system processes, and resolving performance issues without restarting the system.

---

## 🧠 Key Concepts Covered
- Process Monitoring (top, ps)
- Process Investigation (PID, PPID analysis)
- Process Control (kill, renice)
- Zombie Process Detection
- CPU Usage Analysis
- Troubleshooting Workflow

---

## 🚨 Problem Scenario
A Linux system became slow and unresponsive:
- SSH sessions were lagging
- Services were degraded
- CPU usage was abnormally high

Goal:
- Identify the problematic process
- Investigate root cause
- Restore system performance

---

## 🔍 Investigation Steps

### 1. Monitor system usage
top

### 2. Find high CPU processes
ps aux --sort=-%cpu | head -20

### 3. Analyze process hierarchy
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -10

### 4. Detect zombie processes
ps aux | awk '$8=="Z"'

Observation:
A process was consuming ~95% CPU continuously, indicating a stuck or looping process.

---

## 🛠️ Solution Approach

Get process ID
ps aux | grep <process_name>

Graceful termination
kill -15 <PID>

Force termination (if needed)
kill -9 <PID>

Reduce priority (alternative)
renice +10 -p <PID>

Verify
ps aux | grep <process_name>

Result:
CPU usage normalized and system performance restored.

---

## 📊 Commands Used

top – Real-time monitoring  
ps aux – Process listing  
ps -eo – Detailed process view  
kill – Terminate process  
renice – Adjust priority  
htop – Interactive monitoring  
jobs – Background jobs  
bg / fg – Job control  
& – Run process in background  

---

## 📂 Project Structure

```bash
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
```
---

## 📜 Scripts

monitor_cpu.sh – Lists top CPU-consuming processes  
kill_high_cpu.sh – Terminates process using PID  

---

## 📈 Output

Generated using:
top -b -n1 > outputs/top_output.txt

---

## 🎯 Real Scenario

A Python script entered an infinite loop due to a missing exit condition.

Steps taken:
- Identified using top
- Verified using ps
- Terminated using kill -9
- Fixed script logic

---

## 📚 Learning

- Use kill -15 before kill -9  
- High CPU usually means a bug  
- renice helps control load  
- Zombie processes require parent handling  
- Always verify after action  

---

## 🚀 Future Improvements
- Add automation using cron
- Add alerting system
- Integrate monitoring tools

---

## 👨‍💻 Author
Kapil Kumbhare  
Linux | DevOps | Cloud Enthusiast
