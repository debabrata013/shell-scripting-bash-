read -p "Enter your marks: " marks
# if [ $marks -gt 40 ]
# then
# echo "You are PASS"
# else
# echo "You are FAIL"
# fi

if [ $marks -gt 80 ]
then echo "You got Distiction"
elif [ $marks -gt 60 ]
then echo "You got First class"
elif [ $marks -gt 40 ]
then echo "You got Second class"
else echo "You are FAIL"
fi
echo "========================================================================"
echo "a = date , b = time , c = hostname , d= ls "
read -p "Enter your choice: " choice
case $choice in
a ) echo "Date is:"
    date
    echo calender
    echo "~~~~~~~~~~~~~~~~~~~~~~~~~~~~";
    cal
    echo "=======================================";;
b ) echo "Time is: $(date +%T)";;
c ) echo "Hostname is: $(hostname)";;
d ) echo "ls output: $(ls)";;
*) echo "Invalid choice"
esac