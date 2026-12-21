#!/bin/env bash

free -mt| grep "Total" 


freespace=$(free -mt| grep "Total" |awk '{print $4} ')
th=500

if [[ $freespace -lt $th ]]
then
	echo "Warning ram is running low bhai kuch chize hatana hoga else koi new server use karna hoga ! \n aub itna $freespace mb ram bacha hai bhai "| mail -s "Ram alert on server " pattnaikd833@gmail.com
	
else
	echo "Ram is suffecient $freespace Mb free hai  !" | mail -s "Ram status in devserver " pattnaikd833@gmail.com

fi


	


