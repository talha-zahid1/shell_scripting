#!/bin/bash
<<smnt
Aynthing here won't be executed
smnt
read -p "Enter the name: " name


if  [[ $name == "Talha" ]];
then
	echo "Legend"
elif [[ $name == "Junaid" ]];
then 
	echo "Jawan"
else 
	echo "Not a legend"
fi
