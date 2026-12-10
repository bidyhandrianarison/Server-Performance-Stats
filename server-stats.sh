#! /usr/bin/env bash

if command -v free > /dev/null 2>&1; then
    echo "=== Utilisation de la mémoire ==="
    free -h
elif command -v vm_stat > /dev/null 2>&1; then
    echo "=== Mémoire MacOS ==="
    total_bytes=$(sysctl -n hw.memsize)
    free_pages=$(vm_stat | awk '/Pages free/ { gsub(/\./, "", $3);print $3 }')
    page_size=$(pagesize)

    total_mib=$((total_bytes / 1024 / 1024))
    free_mib=$((free_pages * page_size /1024 /1024))
    used_mib=$((total_mib - free_mib))
    used_percent=$((used_mib * 100 / total_mib))

    echo "Total : ${total_mib} Mio"
    echo "Utilisée : ${used_mib} Mio (${used_percent} %)"
    echo "Libre : ${free_mib} Mio"
else
    echo "=== Impossible de trouver free ou vm_stat ==="
    exit 1
fi

echo "=== Utilisation du disque ==="
df -h /

echo "=== Utilisation du processus ==="
ps -Ao pid,comm,%cpu,%mem | sort -k3 -nr | head -n 5

echo "=== Top 5 processus consommant mémoire ==="
ps -Ao pid,comm,%cpu,%mem | sort -k4 -nr | head -n 5

echo "=== Utilisation totale du CPU ==="
top -l 1 | awk '/CPU usage/ {
  user = $3
  sys = $5
  idle = $7
  gsub(/%/, "", user)
  gsub(/%/, "", sys)
  gsub(/%/, "", idle)
  printf "Utilisation CPU : %.2f%% (user + système), %.2f%% inactif\n", user + sys, idle
}'
