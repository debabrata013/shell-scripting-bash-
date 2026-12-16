## WHAT IS SHELL SCRIPTING?
Shell script consist of set of commands to perform a task.
All the commands execute sequentially.
Some task like file manipulation, program execution, user interaction, automation of task etc can be done.

### HOW TO RUN A SCRIPT..
Make sure script has execute permission rwx
Run using
./script.sh
/path/script.sh
bash script.sh
Ctrl+C to terminate
Ctrl+z to stop

## COMMENTS
Using #
#This is a comment
Multi-line comment


<<comment
...
your comment here
...
comment
### -
## How to define an array?
myArray=( 1 2 Hello "Hey man")
ARRAYS
How to get values from an array?
echo "${myArray[0]}"
echo "${myArray[1]}"

## HOW TO USE ARGUMENTS IN FUNCTIONS?
addition() {
local num1=$1
local num2=$2
let sum=$num1+$num2

echo "Sum of $num1 and $num2 is $sum"

}

myfun 12 13