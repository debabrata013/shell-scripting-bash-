read -p "Enter you name: " name
read -p "Enter you age: " age
read -p "Enter you city: " city

echo "Name: $name Age: $age City: $city"
echo "========================================================================"
a=10
b=20
let ans=$a*$b
echo "Multiplication of $a and $b is $ans"
echo "Addition is $(($a+$b))"


a=$a+2