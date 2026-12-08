#!/bin/bash

echo "================================"
echo "      SERVER HEALTH CHECK"
echo "================================"

echo "Server IP Address:"
hostname -I

echo "--------------------------------"

echo "Internet Connectivity:"
if ping -c 1 -W 2 google.com > /dev/null 2>&1
then
    echo "Internet: CONNECTED"
else
    echo "Internet: DISCONNECTED"
fi

echo "--------------------------------"

echo "Nginx Service Status:"
if systemctl is-active --quiet nginx
then
    echo "Nginx: RUNNING"
else
    echo "Nginx: NOT RUNNING"
fi

echo "--------------------------------"

echo "Port 80 Status:"
if ss -tln | grep -q ':80 '
then
    echo "Port 80: LISTENING"
else
    echo "Port 80: NOT LISTENING"
fi

echo "--------------------------------"
echo "--------------------------------"

echo "CPU Usage:"
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')

echo "CPU Usage: ${CPU_USAGE}%"

if (( $(echo "$CPU_USAGE > 80" | bc -l) ))
then
    echo "WARNING: HIGH CPU USAGE!"
else
    echo "CPU Status: NORMAL"
fi

echo "--------------------------------"

echo "Memory Usage:"
free -h

echo "--------------------------------"

echo "Disk Usage:"
df -h /

echo "================================"
echo "       CHECK COMPLETED"
echo "================================"

echo "--------------------------------"
echo "Server monitoring completed successfully!"

echo "--------------------------------"
echo "CPU monitoring feature branch test"
