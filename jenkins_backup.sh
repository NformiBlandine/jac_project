#!/bin/bash

# Set backup path and timestamp
BACKUP_DIR="/home/ubuntu/jenkins_backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="jenkins_backup_$TIMESTAMP.tar.gz"

# Create backup directory if it doesn't exist
mkdir -p $BACKUP_DIR

# Backup the Jenkins volume
docker run --rm \
  -v jenkins_home:/jenkins_home \
  -v $BACKUP_DIR:/backup \
  alpine \
  tar czvf /backup/$BACKUP_FILE -C /jenkins_home .

echo "✅ Jenkins backup completed: $BACKUP_DIR/$BACKUP_FILE"

