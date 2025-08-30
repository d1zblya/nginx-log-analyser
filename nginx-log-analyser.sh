#!/bin/sh

echo "#############################################################"
echo "Top 5 IP addresses with the most requests:"
awk '{print $1}' nginx-access.log.txt | sort | uniq -c | sort -nr | head -n 5 | awk '{print $2 " - " $1 " requests"}'

echo "#############################################################"

echo "Top 5 most requested paths:"
awk '{print $7}' nginx-access.log.txt | sort | uniq -c | sort -nr | head -n 5 | awk '{print $2 " - " $1 " requests"}'

echo "#############################################################"

echo "Top 5 response status codes:"
awk '{match($0, /"[^"]*" ([0-9]{3})/, a); print a[1]}' nginx-access.log.txt | sort | uniq -c | sort -nr | head -n 5 | awk '{print $2 " - " $1 " requests"}'

echo "#############################################################"

echo "Top 5 user agents:"
awk -F'"' '$6 != "-" {print $6}' nginx-access.log.txt | sort | uniq -c | sort -nr | head -n 5 | awk '{count=$1; $1=""; print $0 " - " count}' | sed 's/^[ \t]*//;s/[ \t]*$//'
echo "#############################################################"
