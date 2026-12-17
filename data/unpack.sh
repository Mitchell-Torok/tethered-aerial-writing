#!/usr/bin/env bash
# Decompress every flight log in place (log.csv.gz -> log.csv) and reassemble the split
# whole-day log. The .gz files are kept, and the resulting log.csv files are git-ignored.
set -e
cd "$(dirname "$0")"
for f in $(find . -name 'log.csv.gz'); do
    d=$(dirname "$f"); [ -f "$d/log.csv" ] || gunzip -k -c "$f" > "$d/log.csv"
    echo "unpacked $d/log.csv"
done
W=open_day_2026-09-05/flight_logs/mpc_test_20260905_084347
if [ ! -f "$W/log.csv" ]; then
    zcat "$W/log.part1.csv.gz" "$W/log.part2.csv.gz" "$W/log.part3.csv.gz" > "$W/log.csv"
    echo "reassembled $W/log.csv ($(wc -l < "$W/log.csv") rows)"
fi
