#!/bin/bash
# Check if the connection to smtp.gmail.com on port 465 is established
# Author: Yevgeniy G., http://sys-adm.in

# Sys env / paths / etc
# -------------------------------------------------------------------------------------------\
PATH=$PATH:/bin:/sbin:/usr/bin:/usr/sbin:/usr/local/bin:/usr/local/sbin
SCRIPT_PATH=$(cd `dirname "${BASH_SOURCE[0]}"` && pwd)

# Initial variables
# ---------------------------------------------------\

# one line
# IP=$(dig +short smtp.gmail.com | grep -E "^[0-9.]+$" | head -n1); timeout 3 bash -c "echo QUIT | openssl s_client -connect $IP:465 -brief 2>&1" | grep -q "ESTABLISHED" && echo "CONNECTION ESTABLISHED | IP: $IP" || echo "NOT CONNECT | IP: $IP"

DOMAIN="smtp.gmail.com"
PORT=465
T_OUT=3

# Determine the timeout command
if command -v timeout >/dev/null 2>&1; then
    TIMEOUT_CMD="timeout $T_OUT"
elif command -v gtimeout >/dev/null 2>&1; then
    TIMEOUT_CMD="gtimeout $T_OUT"
else
    TIMEOUT_CMD=""
fi

# Collect IPs for the domain
IPS=$(dig +short "$DOMAIN" | grep -E '^[0-9.]+$')

if [ -z "$IPS" ]; then
    echo "ERROR: Could not resolve $DOMAIN"
    exit 1
fi

for IP in $IPS; do
    # Run the check with timeout
    CHECK=$($TIMEOUT_CMD bash -c "echo QUIT | openssl s_client -connect $IP:$PORT -brief 2>&1")
    
    if echo "$CHECK" | grep -q "CONNECTION ESTABLISHED"; then
        echo "CONNECTION ESTABLISHED | IP: $IP"
    elif echo "$CHECK" | grep -q "Can't use SSL_connect"; then
        echo "SSL ERROR | IP: $IP"
    else
        echo "NOT CONNECT | IP: $IP"
    fi
done