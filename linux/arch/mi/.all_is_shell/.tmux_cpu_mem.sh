#!/bin/sh

# --- CPU ---
cpu_line=$(head -n1 /proc/stat)
# Extract fields
user=$(echo $cpu_line | awk '{print $2}')
nice=$(echo $cpu_line | awk '{print $3}')
system=$(echo $cpu_line | awk '{print $4}')
idle=$(echo $cpu_line | awk '{print $5}')

# Save totals
total=$((user + nice + system + idle))

# Load last values from temp file if exists
tmpfile="/tmp/.tmux_cpu_mem"
if [ -f "$tmpfile" ]; then
    . "$tmpfile"
    delta_total=$((total - prev_total))
    delta_idle=$((idle - prev_idle))
    cpu=$((100 * (delta_total - delta_idle) / delta_total))
else
    cpu=0
fi

# Save current values
echo "prev_total=$total" > "$tmpfile"
echo "prev_idle=$idle" >> "$tmpfile"

# --- Memory ---
mem_info=$(grep MemAvailable /proc/meminfo)
mem_total=$(grep MemTotal /proc/meminfo | awk '{print $2}')
mem_avail=$(echo $mem_info | awk '{print $2}')
mem_used=$(( (mem_total - mem_avail) / 1024 ))
mem_total_mb=$(( mem_total / 1024 ))

# Output in nice format
echo "CPU:${cpu}% MEM:${mem_used}M/${mem_total_mb}M"
