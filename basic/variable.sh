#!/opt/homebrew/bin/bash
var="Debabrata Patnaik"
age=21

echo "my name is $var and age is $age"
output=$(hostname)
readonly constantVar="hello"
echo "my hostname is $output"

echo "constant variable: $constantVar"

myArray=( 1 2 Hello "Hey man" Hi ok okokok mana mai hu sick)

# How to get values from an array?
echo " Element at index 0: ${myArray[0]}"
echo " Element at index 3: ${myArray[3]}"
echo "All Vlauses of myArray[*]: ${myArray[*]}"
echo "All Vlauses of myArray[@]: ${myArray[@]}"
echo "length of the array: ${#myArray[*]}"
echo "srart from 2nd index: ${myArray[*]:1}"
echo "starting from 2nd index and we need 2 variabls value: ${myArray[*]:1:2}"
echo "========================================================================"
mynumarray=(1 2 3 4 5 6 7 8 9 10)
mynumarray+=(11 12 13 14 15)
echo "adding extra values: ${mynumarray[*]}"

echo "========================================================================"
string="Hello, World!"

echo "length of the string ${#string}"
echo "extract value from 1st index for 5 characters: ${string:1:5}"
echo "Uppercare the string----: ${string^^}"
echo "lowercare the string----: ${string,,}"




echo "========================================================================"

# key - value pair
declare -A myAssocArray

myAssocArray=( [name]="Debabrata" [age]="21" [city]="Bhubaneswar" )

echo "name: ${myAssocArray[name]}"
echo "age: ${myAssocArray[age]}"
echo "city: ${myAssocArray[city]}"