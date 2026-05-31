#!/bin/bash

TIMESTAMP=$(date +"%d%m%Y-%H%M%S")

zip -j osboot/farewell_backup_$TIMESTAMP.zip \
osboot/bzImage \
osboot/single.gz \
osboot/multi.gz \
osboot/farewell.iso

echo "Backup selesai!"
