#!/bin/bash
# ==============================================================================
# Script Name : sysinfo.sh
# Description : Displays system hardware, memory, date, and top CPU processes.
# Author      : Yash Sharma
# Roll Number : 2601730495
# University  : K.R. Mangalam University (KRMU)
# ==============================================================================

set -u

echo "============================================================"
echo "               SYSTEM INFORMATION REPORT"
echo "============================================================"
echo "Author      : Yash Sharma"
echo "Roll Number : 2601730495"
echo "Date & Time : $(date)"
echo "Hostname    : $(hostname)"
echo "------------------------------------------------------------"

# CPU Model and Core Count
if command -v lscpu >/dev/null 2>&1; then
    CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
    CPU_CORES=$(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
fi

if [ -z "${CPU_MODEL:-}" ] && [ -r /proc/cpuinfo ]; then
    CPU_MODEL=$(awk -F: '/model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo)
fi

if [ -z "${CPU_CORES:-}" ]; then
    CPU_CORES=$(nproc 2>/dev/null || echo "Unknown")
fi

echo "CPU Model   : ${CPU_MODEL:-Unavailable}"
echo "CPU Cores   : ${CPU_CORES:-Unavailable}"
echo "------------------------------------------------------------"

# Total and Used RAM
if command -v free >/dev/null 2>&1; then
    RAM_TOTAL=$(free -h | awk '/^Mem:/ {print $2}')
    RAM_USED=$(free -h | awk '/^Mem:/ {print $3}')
    RAM_AVAIL=$(free -h | awk '/^Mem:/ {print $7}')
    echo "Total RAM   : ${RAM_TOTAL:-Unavailable}"
    echo "Used RAM    : ${RAM_USED:-Unavailable}"
    echo "Avail RAM   : ${RAM_AVAIL:-Unavailable}"
elif [ -r /proc/meminfo ]; then
    awk '
        /^MemTotal:/     { total=$2 }
        /^MemAvailable:/ { avail=$2 }
        /^MemFree:/      { free=$2 }
        END {
            if (avail == 0) avail = free;
            used = total - avail;
            printf "Total RAM   : %.2f GiB\n", total / 1048576;
            printf "Used RAM    : %.2f GiB\n", used / 1048576;
            printf "Avail RAM   : %.2f GiB\n", avail / 1048576;
        }
    ' /proc/meminfo
else
    echo "RAM Info    : Neither 'free' nor '/proc/meminfo' is available."
fi
echo "------------------------------------------------------------"

# Top 3 Processes by CPU Usage
echo "Top 3 Processes by CPU Usage:"
if ps -eo pid,comm,%cpu,%mem --sort=-%cpu >/dev/null 2>&1; then
    ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 4
else
    ps aux | head -n 4
fi

echo "============================================================"
echo "Report generated successfully."
