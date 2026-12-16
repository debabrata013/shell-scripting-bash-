#!/usr/bin/env bash
for i in 1 2 3 5 6 8 9
do
   echo $i
done
echo "========================================================================"
for message in Hello How are you "Be cool"
do
  echo $message
done
echo "========================================================================"
for num in {1..10}
do
   echo $num
done
echo "========================================================================"
for num in $(ls)
do
   echo $num
done
echo "========================================================================"
count=1
while [ $count -le 10 ]
do
   echo $count
   count=$((count+1))
done
echo "========================================================================"