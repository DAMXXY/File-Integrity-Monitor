#!/bin/bash

TARGET="target_file.txt"

ORIGINAL_HASH=$(sha256sum "$TARGET" | awk '{print $1}')

echo "STARTING TRIPWIRE: Monitoring $TARGET for unauthorized changes..."

while true; do

    CURRENT_HASH=$(sha256sum "$TARGET" | awk '{print $1}')

    if [ "$ORIGINAL_HASH" != "$CURRENT_HASH" ]; then
        echo "--------------------------------------------------"
        echo "WARNING: UNAUTHORIZED USER CREATION DETECTED!"
        echo "--------------------------------------------------"
        ORIGINAL_HASH=$CURRENT_HASH
    fi

    sleep 10
 
done
