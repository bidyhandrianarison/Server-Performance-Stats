#! /usr/bin/env bash

if command -v free > /dev/null 2>&1; then
    echo "=== Utilisation de la mémoire ==="
    free -h
    free | awk '/Mem/ {printf "Mémoire utilisée : %.1f%%\n", $3/$2*100}'
else
    echo "=== Impossible de trouver free  ==="
    exit 1
fi

echo "=== Utilisation du disque ==="
df -h /

echo "=== Utilisation du processus ==="
ps -Ao pid,comm,%cpu,%mem | sort -k3 -nr | head -n 5

echo "=== Top 5 processus consommant mémoire ==="
ps -Ao pid,comm,%cpu,%mem | sort -k4 -nr | head -n 5

echo "=== Utilisation totale du CPU ==="
top -bn2 | awk '/Cpu\(s\)/ {cpu=$8} END {printf "CPU utilisé : %.1f%%\n", 100-cpu}'
