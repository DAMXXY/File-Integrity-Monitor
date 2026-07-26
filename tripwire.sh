#!/bin/bash

# Define the file we want to protect
TARGET="target_file.txt"

# Take the initial snapshot (generate the first digital fingerprint)
# awk '{print $1}' just grabs the hash and drops the filename text
ORIGINAL_HASH=$(sha256sum "$TARGET" | awk '{print $1}')

echo "STARTING TRIPWIRE: Monitoring $TARGET for unauthorized changes..."

# Start an infinite loop that runs forever until you press Ctrl+C
while true; do

    # Generate a fresh fingerprint of the file right now
    CURRENT_HASH=$(sha256sum "$TARGET" | awk '{print $1}')

    # Compare the original fingerprint to the current one
    if [ "$ORIGINAL_HASH" != "$CURRENT_HASH" ]; then
        echo "--------------------------------------------------"
        echo "WARNING: UNAUTHORIZED USER CREATION DETECTED!"
        echo "--------------------------------------------------"
        
        # Reset the original hash to the new one so it stops screaming
        ORIGINAL_HASH=$CURRENT_HASH
    fi

    # Wait 10 seconds before checking again so we don't melt the CPU
    sleep 10
 
done
EOF
