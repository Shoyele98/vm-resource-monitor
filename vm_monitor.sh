#!/bin/bash

# LOG_FILE="/var/log/vm_monitor.log"
# TIMESTAMP=$(date)
# EMAIL_RECEIPENT="blablabla@whatmail.com"

# Prompt user for threshold values for CPU, Memory, and Disk usage
echo ""
read -p "Enter CPU usage threshold (%): " CPU_THRESHOLD
read -p "Enter Memory usage threshold (%): " MEMORY_THRESHOLD
read -p "Enter Disk usage threshold (%): " DISK_THRESHOLD
echo ""

# Display Thresholds
echo "========== THRESHOLDS =========="
echo -e "CPU: $CPU_THRESHOLD
DISK: $DISK_THRESHOLD
MEMORY: $MEMORY_THRESHOLD"
echo "========== THRESHOLDS =========="

# Function to check CPU usage percentage
function check_cpu {
  cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')  
  echo "$cpu_usage"
}

# Function to check Memory (RAM) usage percentage
function check_mem {
  mem_usage=$(free | awk '/Mem:/ {printf("%.2f", $3/$2 * 100)}')
  echo "$mem_usage"
}

# Function to check Disk usage percentage on root ('/') partition
function check_disk {
  disk_usage=$(df / | awk 'NR==2 {gsub(/%/, "", $5); print $5}')
  echo "$disk_usage"
}

# Run checks and store results
CPU_USAGE=$(check_cpu)
DISK_USAGE=$(check_disk)
MEM_USAGE=$(check_mem)

echo -e "
*
*
*
"

# Display CPU usage
echo -e "=============== ALERT ===============\n"
if (( $(echo "$CPU_USAGE > $CPU_THRESHOLD" | bc -l) )); then
  echo "CPU usage is high: ${CPU_USAGE}%"
else
  echo "CPU usage OK: ${CPU_USAGE}%"
fi

# Display Disk usage
if (( $(echo "$DISK_USAGE > $DISK_THRESHOLD" | bc -l) )); then
  echo "Disk usage is high: ${DISK_USAGE}%"
else
  echo "Disk usage OK: ${DISK_USAGE}%"
fi

# Display and evaluate Memory usage
if (( $(echo "$MEM_USAGE > $MEMORY_THRESHOLD" | bc -l) )); then
  echo "Memory usage is high: ${MEM_USAGE}%"
else
  echo "Memory usage OK: ${MEM_USAGE}%"
fi
echo ""
echo "=============== ALERT ==============="
