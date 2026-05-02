#!/bin/bash

# ============================
# System Health Monitor Script
# ============================

LOG_FILE="$HOME/projects/monitor_system_health/logs/health_$(date +%Y-%m-%d).log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

CPU_THRESHOLD=80
MEM_THRESHOLD=80
DISK_THRESHOLD=85

# --- CPU Usage ---
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1 | cut -d'.' -f1 | tr -d ' ')

# --- Memory Usage ---
MEM_TOTAL=$(free | grep Mem | awk '{print $2}')
MEM_USED=$(free | grep Mem | awk '{print $3}')
MEM_PERCENT=$(( MEM_USED * 100 / MEM_TOTAL ))

# --- Disk Usage ---
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')

# --- Log Header ---
echo "========================================" >> "$LOG_FILE"
echo "[$TIMESTAMP] System Health Check"        >> "$LOG_FILE"
echo "  CPU Usage   : ${CPU_USAGE}%"           >> "$LOG_FILE"
echo "  Memory Usage: ${MEM_PERCENT}%"         >> "$LOG_FILE"
echo "  Disk Usage  : ${DISK_USAGE}%"          >> "$LOG_FILE"

# --- Alert Logic ---
ALERT=0

if [ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ]; then
    echo "  [ALERT] CPU usage is HIGH: ${CPU_USAGE}%" >> "$LOG_FILE"
    ALERT=1
fi

if [ "$MEM_PERCENT" -gt "$MEM_THRESHOLD" ]; then
    echo "  [ALERT] Memory usage is HIGH: ${MEM_PERCENT}%" >> "$LOG_FILE"
    ALERT=1
fi

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    echo "  [ALERT] Disk usage is HIGH: ${DISK_USAGE}%" >> "$LOG_FILE"
    ALERT=1
fi

if [ "$ALERT" -eq 0 ]; then
    echo "  [OK] All systems normal." >> "$LOG_FILE"
fi

echo "========================================" >> "$LOG_FILE"
# --- Email Alert (Future Enhancement) ---
echo "[$TIMESTAMP] Alert check complete. Email notification can be configured here." >> "$LOG_FILE"
