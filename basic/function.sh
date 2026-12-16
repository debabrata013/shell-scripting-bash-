function hi {
    echo "hi"
}
hello-dosto (){
    echo "hello dosto"
}
hi
hello-dosto
echo "======================arg================"

addition() {
   echo "To get no. of arguments : $#"
   echo "To display all arguments : $@"
local num1=$1
local num2=$2
# let sum=$num1+$num2
sum=$((num1+num2))

echo "Sum of $num1 and $num2 is $sum"

}
addition 12 13