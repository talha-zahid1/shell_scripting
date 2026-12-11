#!/bin/bash

<<cmt
This is for every type of loops 

$1 is argument which is for folder name
$2 is start range
$3 is end range
cmt
<<for_loop
for (( i=$2 ; i<=$3 ; i++ ));
do 
	rm -r "$1$i"
done
for_loop


num=0
while [[ $num -le 5 ]]
do 
     echo "lol"
     ((num++))
done     


