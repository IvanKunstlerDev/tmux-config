#!/bin/bash
get_ip() {
    curl -s --max-time 2 https://ifconfig.me/ip 2>/dev/null
}

get_local_ip() {
    ip -j address show eth3 | jq -r '.[0].addr_info.[0].local'
}

ip=$(get_local_ip)

if [ -z "$ip" ]; then
    echo "  #S  󰖟 No hay red"
else
    echo "  #S  󰖟 $ip"
fi
