#!/bin/bash

# ================================================
#   Network Health Check Script
# ================================================

REPORT_FILE="$HOME/network_report.txt"
DIVIDER="=============================================="

log() {
    echo "$1" | tee -a "$REPORT_FILE"
}

> "$REPORT_FILE"

log "$DIVIDER"
log "         NETWORK HEALTH CHECK REPORT"
log "$DIVIDER"
log ""

# 1. SERVER INFORMATION
log "[ SERVER INFORMATION ]"
log "----------------------------------------------"
log "Hostname     : $(hostname)"
log "Current User : $(whoami)"
log "Date & Time  : $(date '+%Y-%m-%d %H:%M:%S')"
log ""

# 2. NETWORK INFORMATION
log "[ NETWORK INFORMATION ]"
log "----------------------------------------------"
IP_ADDRESS=$(hostname -I 2>/dev/null | awk '{print $1}')
GATEWAY=$(ip route 2>/dev/null | grep '^default' | awk '{print $3}' | head -1)
DNS=$(cat /etc/resolv.conf 2>/dev/null | grep '^nameserver' | awk '{print $2}' | head -1)
log "IP Address       : ${IP_ADDRESS:-Not found}"
log "Default Gateway  : ${GATEWAY:-Not found}"
log "DNS Server       : ${DNS:-Not found}"
log ""

# 3. INTERNET CONNECTIVITY
log "[ INTERNET CONNECTIVITY ]"
log "----------------------------------------------"
if ping -c 2 -W 3 8.8.8.8 > /dev/null 2>&1; then
    log "Internet Connectivity : UP"
else
    log "Internet Connectivity : DOWN"
fi
log ""

# 4. DNS RESOLUTION
log "[ DNS RESOLUTION ]"
log "----------------------------------------------"
if nslookup google.com > /dev/null 2>&1; then
    log "DNS Resolution : WORKING"
else
    log "DNS Resolution : FAILED"
fi
log ""

# 5. WEBSITE AVAILABILITY
log "[ WEBSITE AVAILABILITY ]"
log "----------------------------------------------"
for site in google.com github.com amazon.com; do
    if curl -s --max-time 5 --head "https://$site" > /dev/null 2>&1; then
        log "$site : UP"
    else
        log "$site : DOWN"
    fi
done
log ""

log "$DIVIDER"
log "  Report saved to: $REPORT_FILE"
log "  Completed at: $(date '+%Y-%m-%d %H:%M:%S')"
log "$DIVIDER"