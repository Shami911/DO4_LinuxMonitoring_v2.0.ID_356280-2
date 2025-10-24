#!/bin/bash

cpu_node=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
memory_node=$(free -m | awk '/Mem:/ {print $4}' )
disk_node=$(df -h / | awk 'NR==2 {print $4}' | sed 's/G//')

# === Формирование html/текста в формате Prometheus ===
cat <<EOF > /var/www/html/metrics.html
# HELP my_cpu_usage_percent CPU usage percentage
# TYPE my_cpu_usage_percent gauge
my_cpu_usage_percent $cpu_node

# HELP my_memory_free_mb Free memory in MB
# TYPE my_memory_free_mb gauge
my_memory_free_mb $memory_node

# HELP my_disk_free_gb Free disk space on root in GB
# TYPE my_disk_free_gb gauge
my_disk_free_gb $disk_node
EOF
