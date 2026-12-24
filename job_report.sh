#!/bin/bash

if [ $# -eq 0 ] || [ ! -f "$1" ] || [ ! -r "$1" ]; then
    echo "Input file required"
    exit 1
fi

mkdir -p reports

awk '$3 == "OK" {print $1}' "$1" | sort -u > reports/successful_users.txt

chmod 640 reports/successful_users.txt

count=$(wc -l < reports/successful_users.txt)

echo "Successful users: $count"
