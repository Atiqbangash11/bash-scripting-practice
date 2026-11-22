#!/bin/bash

#Single vs double Quotes
name="Ali"
echo "$name"  #the double qoutes show variable data
echo '$name'  #The single qoutes show every thing not the variables
echo $name

#Globing    (searches multiple files automatically)
touch a.txt b.txt c.txt d.txt ab.txt bd.txt
echo *.txt 
echo a?.txt
echo [abcd]*.txt
echo ?.txt
echo c.[tvb]xt
echo [!a].txt
echo .[!.]*

shopt -s nullglob
mkdir -p backup
for file in a?.txt 
do
	cp -v -- "$file" backup/
done

shopt -s globstar
ls **/*.txt
shopt -u globstar

shopt -s extglob
echo a*@(.txt|.bin)
shopt -u extglob
touch backup{1,2,3,4,5}.log
shopt -s extglob
ls @(*.txt|*.pdf)

files=(*.txt)
echo "${#files}"
for file in "$files"
do
	echo "$file"
done



#Escaping
echo "He said \"hello\"" # the \ symbol treats it a string not special meaning character
echo "i have \$100 in cash "

#Word Splitting 
file="New file.txt"
touch $file #it will create two files if we avoid the "" the name is broken 
touch "$file"  #correct way

#Parameter expansion
cite="islamabad"
echo ${cite:4:4}
echo ${cite#isl}
echo ${cite%bad}
echo ${cite:-unknown}

#command Substition + Arithmetic
a=$(5+5)
b=$((5+5))
echo $a
echo $b


