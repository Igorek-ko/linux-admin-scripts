#!/bin/bash
TARGET="8.8.8.8"
DATE=$(date "+%Y-%m-%d %H:%M:%S")
if ping -c 1 -W 2 $TARGET > /dev/null; then
echo "$DATE - Связь с $TARGET есть" >> ~/net_log.txt
else 
echo "$DATE - ОШИБКА: $TARGET недоступен!" >> ~/net_log.txt
fi
