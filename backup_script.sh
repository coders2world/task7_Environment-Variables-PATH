#!/bin/bash

################################################################################
# Script Name: backup_script.sh
# Description: Automated backup of important directories
# Usage: ./backup_script.sh
################################################################################

# Variables
BACKUP_DIR="$HOME/backups"
SOURCE_DIR="$HOME/documents"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="$BACKUP_DIR/backup_$DATE.tar.gz"

echo "╔════════════════════════════════════╗"
echo "║     AUTOMATED BACKUP SCRIPT       ║"
echo "╚════════════════════════════════════╝"
echo ""

# Create directories if they don't exist
echo "→ Preparing backup directories..."
mkdir -p "$BACKUP_DIR"
mkdir -p "$SOURCE_DIR"

# Create sample files to backup
echo "→ Creating sample files..."
echo "Document 1 - Created on $DATE" > "$SOURCE_DIR/document1.txt"
echo "Document 2 - Important data" > "$SOURCE_DIR/document2.txt"
echo "Document 3 - Backup test" > "$SOURCE_DIR/document3.txt"

# Display source files
echo ""
echo "Files to backup from $SOURCE_DIR:"
ls -lh "$SOURCE_DIR"
echo ""

# Create backup
echo "→ Creating backup archive..."
if [ -d "$SOURCE_DIR" ]; then
    tar -czf "$BACKUP_FILE" -C "$HOME" documents 2>/dev/null
    
    # Check if backup was successful
    if [ $? -eq 0 ]; then
        BACKUP_SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')
        echo "✓ Backup created successfully!"
        echo ""
        echo "Backup Details:"
        echo "  • File: $BACKUP_FILE"
        echo "  • Size: $BACKUP_SIZE"
        echo "  • Date: $DATE"
        
        # List all backups
        echo ""
        echo "All backups in $BACKUP_DIR:"
        ls -lh "$BACKUP_DIR"
    else
        echo "✗ Backup failed!"
        exit 1
    fi
else
    echo "✗ Source directory not found: $SOURCE_DIR"
    exit 1
fi

echo ""
echo "╚════════════════════════════════════╝"
echo "Backup completed at: $(date)"
#!/bin/bash

# ---- CONFIG ----
SOURCE_DIR="$HOME/backup_demo"
BACKUP_DIR="$HOME/backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
FILENAME="backup_$DATE.tar.gz"
LOG="$BACKUP_DIR/backup.log"

# ---- CREATE BACKUP DIR ----
mkdir -p "$BACKUP_DIR"

# ---- COMPRESS ----
tar -czvf "$BACKUP_DIR/$FILENAME" "$SOURCE_DIR" >> "$LOG" 2>&1

# ---- VERIFY ----
if [ $? -eq 0 ]; then
    echo "[$DATE] SUCCESS: $FILENAME created." >> "$LOG"
else
    echo "[$DATE] FAILED: Backup error." >> "$LOG"
fi

# ---- CLEANUP: Keep only last 7 backups ----
cd "$BACKUP_DIR"
ls -tp *.tar.gz | grep -v '/$' | tail -n +8 | xargs -I {} rm -- {}

