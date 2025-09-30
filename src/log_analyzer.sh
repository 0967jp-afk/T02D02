#!/bin/bash

# Анализатор лог-файлов
if [ $# -ne 1 ]; then
    echo "Использование: $0 <лог-файл>"
    exit 1
fi

LOG_FILE="$1"

if [ ! -f "$LOG_FILE" ] || [ ! -r "$LOG_FILE" ]; then
    echo "0 0 0"
    exit 0
fi

awk -F' — ' '
BEGIN { 
    total = 0
    changes = 0
    delete paths
    delete last_hash
}
!/^#/ && NF >= 5 {
    total++
    path = $1
    hash = $4
    # Убираем пробелы
    gsub(/^[ \t]+|[ \t]+$/, "", path)
    gsub(/^[ \t]+|[ \t]+$/, "", hash)
    
    if (path != "" && hash != "") {
        paths[path] = 1
        
        if (path in last_hash && last_hash[path] != hash) {
            changes++
        }
        last_hash[path] = hash
    }
}
END {
    unique = 0
    for (p in paths) unique++
    print total " " unique " " changes
}' "$LOG_FILE"
