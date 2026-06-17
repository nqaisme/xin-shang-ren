#!/bin/bash

counter=1

# Đổi sang tên tạm
for file in *.jpg; do
    [ -f "$file" ] || continue
    mv "$file" "__tmp_${counter}.jpg"
    ((counter++))
done

# Đổi sang tên cuối cùng
counter=1
for file in __tmp_*.jpg; do
    mv "$file" "image${counter}.jpg"
    ((counter++))
done