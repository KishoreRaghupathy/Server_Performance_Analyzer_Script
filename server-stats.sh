#!/bin/bash

# ===============================================
#     INTERACTIVE SERVER PERFORMANCE ANALYSER
# ===============================================

# ------------ FUNCTIONS -------------

cpu_usage() {
    echo "➡️  TOTAL CPU USAGE"
    cpu_idle=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}' | cut -d. -f1)
    cpu_usage=$((100 - cpu_idle))
    echo "CPU Usage: $cpu_usage%"
    echo
}
memory_usage() {
    echo "➡️  MEMORY USAGE"
    free -m | awk 'NR==2{
        printf "Used: %s MB / Total: %s MB (%.2f%%)\n",
        $3, $2, $3*100/$2
    }'
    echo
}

disk_usage() {
    echo "➡️  DISK USAGE (ROOT PARTITION)"
    df -h / | awk 'NR==2 {
        printf "Used: %s / Total: %s (%s Used)\n", $3, $2, $5
    }'
    echo
}

top_cpu_processes() {
    echo "➡️  TOP 5 PROCESSES BY CPU USAGE"
    ps -eo pid,comm,%cpu --sort=-%cpu | head -6
    echo
}

top_memory_processes() {
    echo "➡️  TOP 5 PROCESSES BY MEMORY USAGE"
    ps -eo pid,comm,%mem --sort=-%mem | head -6
    echo
}

run_all() {
    echo "====================================="
    echo "       FULL SERVER PERFORMANCE REPORT"
    echo "====================================="
    cpu_usage
    memory_usage
    disk_usage
    top_cpu_processes
    top_memory_processes
}

# New: Compact Output (Raw Stats)
run_all_compact() {
    cpu_usage
    memory_usage
    disk_usage
    top_cpu_processes
    top_memory_processes
}

# ------------ MAIN MENU -------------

while true; do
    echo "====================================="
    echo "     SERVER STATS MENU (AUTOMATION)"
    echo "====================================="
    echo "1. Total CPU Usage"
    echo "2. Total Memory Usage"
    echo "3. Total Disk Usage"
    echo "4. Top 5 CPU-consuming processes"
    echo "5. Top 5 Memory-consuming processes"
    echo "6. Run ALL stats (Full Report)"
    echo "7. Exit"
    echo "8. Run ALL stats (Compact Output Only)"
    echo "-------------------------------------"
    read -p "Choose an option (1-8): " choice
    echo

    case $choice in
        1) cpu_usage ;;
        2) memory_usage ;;
        3) disk_usage ;;
        4) top_cpu_processes ;;
        5) top_memory_processes ;;
        6) run_all ;;
        7) echo "Exiting..."; exit 0 ;;
        8) run_all_compact ;;
        *) echo "❌ Invalid option. Please try again." ;;
    esac

    echo "Press Enter to return to menu..."
    read
done
# ===============================================
