# Backup Documentation

## Tool Used
- tar, gzip

## Source Directory
~/backup_demo

## Backup Location
~/backups/

## Archive Format
backup_YYYY-MM-DD_HH-MM-SS.tar.gz

## Backup Script
~/backup_script.sh

## Cron Schedule
Runs daily at 2:00 AM
Cron entry: 0 2 * * * /bin/bash ~/backup_script.sh

## Retention Policy
Last 7 backups are kept; older ones are auto-deleted.
