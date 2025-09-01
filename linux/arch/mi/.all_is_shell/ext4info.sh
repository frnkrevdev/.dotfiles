#!/bin/bash
#
# ext4info - Ultra-minimal disk usage + reserved space viewer
# Author: frnkrevdev (Franco Padua)
# Description: Displays ext4 disk usage including reserved blocks and overhead metadata.

# Use this command for detailed ext4fs - e.g: sudo debugfs -R "stats" /dev/sd<XY>

# Loop through all mounted ext4 partitions
df -hT | grep '^/dev/' | awk '$2=="ext4" {print $1}' | while read -r dev; do
    # Basic info from df
    info=$(df -hT "$dev" | tail -1)
    size=$(echo "$info" | awk '{print $3}')
    used=$(echo "$info" | awk '{print $4}')
    avail=$(echo "$info" | awk '{print $5}')
    fstype=$(echo "$info" | awk '{print $2}')

    # Reserved blocks & block size from tune2fs
    #reserved=$(sudo tune2fs -l "$dev" | grep "Reserved block count" | awk '{print $4}')
    #blocksize=$(sudo tune2fs -l "$dev" | grep "Block size" | awk '{print $3}')
    #reserved_bytes=$((reserved * blocksize))
    #reserved_gib=$(awk "BEGIN {printf \"%.2f\", $reserved_bytes / 1024 / 1024 / 1024}")

    # Use debugfs to get block count, block size, and overhead clusters
    stats=$(sudo debugfs -R "stats" "$dev" 2>/dev/null)
    blocks=$(echo "$stats" | awk '/Block count:/ {print $3}')
    overhead=$(echo "$stats" | awk '/Overhead clusters:/ {print $3}')
    blocksize=$(echo "$stats" | awk '/Block size:/ {print $3}')
    reserved=$(echo "$stats" | awk '/Reserved block count:/ {print $4}')
    
    # Calculate metadata overhead in GiB and percentage
    meta_bytes=$((overhead * blocksize))
    meta_gib=$(awk "BEGIN {printf \"%.2f\", $meta_bytes / 1024 / 1024 / 1024}")
    
    reserved_bytes=$((reserved * blocksize))
    reserved_gib=$(awk "BEGIN {printf \"%.2f\", $reserved_bytes / 1024 / 1024 / 1024}")

    echo "=== Disk Information ==="
    printf "%-12s %-6s %-10s %-10s %-10s %-14s %-10s\n" \
    "DEVICE" "FS" "SIZE" "USED" "AVAIL" "META_OH" "RESV_GB"
    echo "-------------------------------------------------------------------------------"

    # Print partition info
    printf "%-12s %-6s %-10s %-10s %-10s %-14s %-10s\n" \
    "$dev" "$fstype" "$size" "$used" "$avail" "${meta_gib}G" "${reserved_gib}G"
done

echo "------------------------------------------------------------------------------"

