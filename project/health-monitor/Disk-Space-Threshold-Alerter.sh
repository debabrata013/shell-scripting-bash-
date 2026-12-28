#!/bin/bash
To="pattnaikd833@gmail.com"
Th=75
flag=0
Subject="Disk Space Alert on $(hostname)"

Body="
 Alert: Disk Space is crossing threshold value of $Th% on $(hostname) at $(date)  \nHear is the detailed report  \n\n"
while read -r FileSys Used Mount;
do
    if [ $Used -gt $Th ]
    then
        flag=1
        Body+="Filesystem : $FileSys , Used : $Used % , Mountpoint : $Mount \n\n"
    fi
done < <(df -h | awk 'NR>1 && $1 !~/tmpfs|none/ {gsub(/%/, "", $5); print $1, $5, $6}')
if [ "$flag" -ne  0 ]
then
	echo -e "$Body" | mail -s "$Subject" "$To" 
else
    echo "Disk space is within limits"
fi