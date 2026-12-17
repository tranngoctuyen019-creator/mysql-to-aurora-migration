#!/usr/bin/env bash
cd ~/migration
date -u +"%Y-%m-%dT%H:%M:%SZ" | tee ketqua/downtime_end.txt
START=$(cat ketqua/downtime_start.txt); END=$(cat ketqua/downtime_end.txt)
echo "Downtime: $(( $(date -u -d "$END" +%s) - $(date -u -d "$START" +%s) )) giay" | tee ketqua/downtime.txt
