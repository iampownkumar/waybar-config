#!/bin/bash

# Use cal to get the current month's calendar
# We use a monospaced font in wofi to keep the alignment
CAL_DATA=$(cal | sed 's/^/ /')

# Show it in wofi
# We use a custom style or dimensions to make it look like a "drop" menu
echo "$CAL_DATA" | wofi --show dmenu \
    --prompt "Calendar" \
    --width 250 \
    --height 210 \
    --cache-file /dev/null \
    --hide-scroll \
    --no-actions
