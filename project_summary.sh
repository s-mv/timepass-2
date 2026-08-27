#!/bin/bash

if [ $# -lt 1 ]; then
  echo "please enter a directory name";
  exit;
fi

dir=$1

if [ ! -e $dir ]; then
  echo "brother this directory doesn't even exist";
  exit;
fi

echo "number of files in that directory:"
ls $dir | awk '{print $1}' | wc -w

echo "total disk usage of the directory:"
du -sh $dir

echo "file list by reverse modification time:"
ls -t $dir

echo "Analysis Completed"
