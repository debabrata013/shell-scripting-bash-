#!/bin/bash
filename="./name.txt"
for name in $(cat $filename)
do
    echo $name
done
echo "========================================================================"
while read name
do 
 echo "Hey $name, welcome"
done < $filename
echo "========================================================================"
#IFS - Internal Field Separator 
echo csv file
filename="./name.csv"
while IFS=',' read a b c 
do 
 echo "name: $a, age: $b, city: $c "
done < $filename