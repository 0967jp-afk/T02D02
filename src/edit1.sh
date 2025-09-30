#!/bin/bash

# Простой скрипт для замены текста с логированием
file=$1
old=$2
new=$3

# Проверяем количество аргументов
if [ $# -ne 3 ]; then
    echo "Ошибка: Используйте: $0 <файл> <старый_текст> <новый_текст>"
    exit 1
fi

# Проверяем существование файла
if [ ! -f "$file" ]; then
    echo "Ошибка: Файл $file не существует!"
    exit 1
fi

# Проверяем доступность файла для записи
if [ ! -w "$file" ]; then
    echo "Ошибка: Нет прав для записи в файл $file!"
    exit 1
fi

# Проверяем существование папки SRC и файла files.log
if [ ! -d "SRC" ]; then
    echo "Ошибка: Папка SRC не существует!"
    exit 1
fi

if [ ! -w "SRC/files.log" ]; then
    echo "Ошибка: Нет прав для записи в файл SRC/files.log!"
    exit 1
fi

# Делаем замену
vim -c "%s/$old/$new/g" -c "wq" "$file"

# Проверяем успешность замены
if [ $? -ne 0 ]; then
    echo "Ошибка: Не удалось выполнить замену в файле $file"
    exit 1
fi

# Получаем данные для лога

if [ $? -ne 0 ]; then
    echo "Ошибка: Не удалось получить размер файла $file"
    exit 1
fi

hash=$(sha256sum "$file" 2>/dev/null | awk '{print $1}')
if [ $? -ne 0 ]; then
    echo "Ошибка: Не удалось вычислить хеш файла $file"
    exit 1
fi

date=$(date +"%Y-%m-%d %H:%M")

# Записываем в лог в нужном формате
echo "$file - $size - $date - $hash - sha256" >> SRC/files.log

if [ $? -ne 0 ]; then
    echo "Ошибка: Не удалось записать в лог-файл SRC/files.log"
    exit 1
fi

echo "Готово! Замена в файле $file записана в лог"
