#!/bin/bash

mkdir -p /home/student/logs

dt=$(date +%Y%m%d-%H%M%S)
LOGFILE=./logs/logfile.$dt.log

echo "Using logfile: $LOGFILE"


while true ;
 do
   sleep 1
   echo "Step" >> $LOGFILE
   date >> $LOGFILE
   done;
