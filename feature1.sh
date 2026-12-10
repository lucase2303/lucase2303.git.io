#feature1 Monitor system resources 

#!/bin/bash

# Feature 1 by Emina
# Monitor CPU and RAM usage

monitor_resources() {
    echo "=== CPU and RAM Usage ==="
    top -bn1 | head -n 5
    free -h
}

monitor_resources
