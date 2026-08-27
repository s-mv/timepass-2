#!/bin/bash

if [ $# -lt 1 ] || [ ! -e $1 ]; then
  dir="$HOME";
else
  dir=$1;
fi

echo "10 largest directories of all time:"
du -sh $dir/* | sort -nr | head -n 10
