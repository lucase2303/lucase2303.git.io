#feature2 Identify the top CPU-consuming

#!/bin/bash

# Feature 2 by Emina
# Show top 5 CPU processes

top_processes() {
    echo "=== Top 5 CPU Processes ==="
    ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
}

top_processes
