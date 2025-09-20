#!/bin/bash

GATEWAY_IP="10.0.0.1"
DEST_IP="8.8.8.8"


if ping -c 3 $GATEWAY_IP &> /dev/null; then
    echo "Gateway $GATEWAY_IP reachable"
else
    echo "Gateway $GATEWAY_IP unreachable"
    exit 1
fi


ROUTE=$(ip route get $DEST_IP)
echo "Route to $DEST_IP: $ROUTE"
if echo "$ROUTE" | grep -q "via $GATEWAY_IP"; then
    echo "Routing correct"
else
    echo "Routing incorrect"
fi


ping -c 3 $DEST_IP


