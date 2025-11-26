📘 Linux Server Performance Analyzer (LSPA) – Full Project Document
Version: 1.0.0

Developer: Kishore R.
Completion Date: 24-Nov-2025

🖥️ 1. Overview

The Linux Server Performance Analyzer (LSPA) is a lightweight, fully interactive Bash script designed for instant server health diagnostics.
It works across Ubuntu, Debian, Fedora, CentOS, and Windows Subsystem for Linux (WSL).

This project provides a snapshot-based performance view of key system resources such as CPU, Memory, Disk, and Processes.

This document merges:
✔ README
✔ Installation Guide
✔ Requirements Validation
✔ Deployment Instructions
✔ Project Closure Report
✔ Future Enhancements

All in one place.

🧩 2. Features
Feature	Description
CPU Usage Analysis	Calculates total CPU usage using top
Memory Usage Summary	Detailed free/used memory with percentages
Disk Usage Report	Human-readable disk consumption of / partition
Top 5 CPU Processes	Highest CPU-consuming processes
Top 5 Memory Processes	Highest RAM-consuming processes
Interactive Menu	Option-based execution
Option 8: Compact Mode	Runs all stats with clean, minimal output
Optional Add-ons	Failed login attempts, uptime, load averages
📜 3. Script Contents (server-stats.sh)
For code check server-stats.sh file 
⚙️ 4. System Requirements
Requirement	Description
OS	Linux / Ubuntu / Debian / Fedora / WSL
Shell	Bash
Mandatory Commands	top, free, df, ps, awk, grep
Optional Packages	acct (failed login analysis), bc
🚀 5. Installation Guide (Ubuntu / WSL)
Step 1 — Download or clone
git clone https://github.com/<your-repo>/LSPA
cd LSPA

Step 2 — Make script executable
chmod +x server-stats.sh

Step 3 — Install optional tools (recommended)
sudo apt update
sudo apt install acct bc -y

▶️ 6. How to Run

Run the script:

./server-stats.sh


Or:

bash server-stats.sh


You will see:

1. CPU Usage
2. Memory Usage
3. Disk Usage
4. Top CPU Processes
5. Top Memory Processes
6. Run All Stats
7. Exit
8. Run All Stats (Compact)

📊 7. Sample Output
For result I have pasted the output as a file name Result.txt 
🔁 8. Optional: Run Automatically with Cron

Open crontab:

crontab -e


Add:

*/5 * * * * /path/to/server-stats.sh >> /var/log/lspa.log

🧪 9. Requirements Validation Summary
ID	Description	Status	Notes
R-100 to R-102	CPU, RAM, Disk Reporting	✔ Complete	Verified using top, free, df
R-103, R-104	Top 5 Processes	✔ Complete	Achieved via ps --sort
R-105	Bash Executability	✔ Complete	Tested in Ubuntu + WSL
O-203	Failed Logins (Optional)	✔ Complete	lastb via acct package
⚠️ 10. Limitations

Single Snapshot Only
Not suitable for long-term trend monitoring.

External Dependencies
Tools like acct and bc may not exist on minimal servers.

Minor Resource Overhead
Frequent cron executions could cause slight CPU load.

🔮 11. Future Enhancements (LSPA v2.0 Roadmap)
Enhancement	Description	Priority
CPU/RAM Alerts	Warning if >80% usage	🔥 High
HTML Reporter	Convert results into HTML	⭐ Medium
Config File Support	Customize # of processes, thresholds	⭐ Medium
📝 12. Project Closure Report
Project Name: Linux Server Performance Analyzer (LSPA)
Version: 1.0.0
Owner: Kishore R.
Completion Date: 24-Nov-2025
✓ Summary

The LSPA Bash script has fulfilled all requirements and is fully functional in WSL and Linux.

✓ Status

All requirements successfully validated and closed.

✓ Risks

Minimal dependencies & single-point snapshot.

✓ Sign-Off
Project Developer: Kishore Raghupathy(Kishore R.)

👤 13. Developer

Kishore R.
🔗 LinkedIn: https://www.linkedin.com/in/kishore-raghupathy-944023274/

📄 14. License

MIT License — Free for personal & commercial use with attribution.
https://roadmap.sh/projects/server-stats

