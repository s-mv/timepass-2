#!/bin/bash

if [ ! -e "students.csv" ]; then
  echo "the file students.csv doesn't even exist!";
  exit;
fi

echo "number of students in the CSE department:"
cat students.csv | grep -i "CSE" | wc -l

echo "number of students in the EE department:"
cat students.csv | grep -i "EE" | wc -l

echo "Analysis Completed"
