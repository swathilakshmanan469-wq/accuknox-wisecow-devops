
#!/bin/bash

LOG_FILE="system_monitor.log"

echo "===== System Monitoring Report ====="
echo "Date: $(date)"

# CPU Usage
CPU_USAGE=$(top -l 1 | awk '/CPU usage/ {print $3}' | sed 's/%//')
echo "CPU Usage: ${CPU_USAGE}%"

# Memory Usage
MEMORY_INFO=$(vm_stat)
echo "Memory Information:"
echo "$MEMORY_INFO"

# Disk Usage
echo "Disk Usage:"
df -h /

# Running Processes
echo "Running Processes:"
ps aux | head -10

# Log report
{
    echo "===== $(date) ====="
    echo "CPU Usage: ${CPU_USAGE}%"
    df -h /
    echo ""
} >> "$LOG_FILE"

echo "Monitoring report saved to $LOG_FILE"

