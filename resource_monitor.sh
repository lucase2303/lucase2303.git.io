#!/bin/bash

# Emina - System Health Monitor

# Function 1: Monitor CPU and RAM
monitor_resources() {
    echo "=== CPU and RAM Usage ==="
    top -bn1 | head -n 5
    free -h
}

# Function 2: Show top CPU processes
top_processes() {
    echo "=== Top 5 CPU Processes ==="
    ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
}

# Command-line arguments
if [ "$1" = "--resources" ]; then
    monitor_resources
    exit
elif [ "$1" = "--top" ]; then
    top_processes
    exit
fi

# Main menu
while true
do
    echo "===== SYSTEM HEALTH MONITOR ====="
    echo "1. Check CPU and RAM"
    echo "2. Show top CPU processes"
    echo "3. Exit"

    read -p "Choose 1-3: " choice

    if [ "$choice" = "1" ]; then
        monitor_resources
    elif [ "$choice" = "2" ]; then
        top_processes
    elif [ "$choice" = "3" ]; then
        echo "Goodbye!"
        break
    else
        echo "Invalid choice. Try again."
    fi
done
