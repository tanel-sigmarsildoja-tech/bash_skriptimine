#teeme suure autobackup skripti
#!/bin/bash

HOME_DIR="/home"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="${SCRIPT_DIR}/home_bcp"
DATE=$(date +%d.%m.%Y)

mkdir -p "$BACKUP_DIR"

for user_path in "$HOME_DIR"/*; do
    if [ -d "$user_path" ] && [ -r "$user_path" ]; then
        username=$(basename "$user_path")
        archive_name="${username}.${DATE}.tar.gz"
        echo "Varundan: $username -> $BACKUP_DIR/$archive_name"
        tar -czf "$BACKUP_DIR/$archive_name" -C "$HOME_DIR" "$username" 2>/dev/null
    fi
done

echo "Varundamine valmis!"
