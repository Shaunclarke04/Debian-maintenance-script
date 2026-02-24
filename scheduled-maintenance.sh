#!/bin/bash
log=/var/log/scheduled-maintenance.log
echo "[$(date '+%Y-%m-%d %H:%M:%S')] Starting Weekly Maintenance..." >> $log
echo "[$(date '+%Y-%m-%d %H:%M:%S')] Updating Repos..." >> $log
apt-get update >> $log 2>&1
echo "[$(date '+%Y-%m-%d %H:%M:%S')] Downloading & Installing Updates..." >> $log
apt-get upgrade -y >> $log 2>&1
echo "[$(date '+%Y-%m-%d %H:%M:%S')] Removing Unused Dependencies..." >> $log
apt-get autoremove -y >> $log 2>&1
echo "[$(date '+%Y-%m-%d %H:%M:%S')] Clearing Apt Cache..." >> $log
apt-get clean >> $log 2>&1
echo "[$(date '+%Y-%m-%d %H:%M:%S')] Rebooting..." >> $log
/sbin/reboot >> $log 2>&1
