#!/bin/bash

# Простой скрипт для замены текста с логированием
file=$1
old=$2
new=$3

# Делаем замену
vim -c "%s/$old/$new/g" -c "wq" "$file"

# Получаем данные для лога
size=$(stat -c%s "$file")
hash=$(shasum -a 256 "$file" | awk '{print $1}')
date=$(date +"%Y-%m-%d %H:%M")

# Записываем в лог в нужном формате
echo "$file - $size - $date - $hash - sha256" >> "files.log"

echo "Готово! Замена в файле $file записана в лог"
