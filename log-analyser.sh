#!/bin/bash
echo "##### Top 5 IP addresses with the most requests #####"
awk '{print $1}' nginx-access.log | sort | uniq -c | sort -nr | head -5 | while read count ip; do
    echo "$ip = $count request"
done

echo  

echo "###### Top 5 most request paths #####"
awk '{print $7}' nginx-access.log | sort | uniq -c | sort -nr | head -5 | while read count path; do
echo "$path = $count request"
done

echo 
echo "###### Top 5 response status codes #####"
awk '{print $9}' nginx-access.log | sort | uniq -c | sort -nr | head -5 | while read count code; do 
echo "$code = $count request"
done
