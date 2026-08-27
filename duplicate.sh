#/bin/bash

if [ $# -lt 1 ] || [ ! -e $1 ]; then
  dir="$HOME";
else
  dir=$1;
fi

find $dir -type f -printf "%f\n" | sort | uniq -d
