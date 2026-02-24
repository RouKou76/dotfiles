#!/bin/bash

# Имя выходного файла
OUTPUT_FILE="output.txt"

# Очистка выходного файла, если он уже существует
> "$OUTPUT_FILE"

# Начинаем с текущей директории
ROOT_DIR=$(pwd)

# Проходим по всем .ts файлам рекурсивно
find "$ROOT_DIR" -type f -name "*.ts" | while read -r FILE; do
    # Печатаем путь к файлу
    echo "Файл: $FILE" >> "$OUTPUT_FILE"
    
    # Выводим содержимое файла
    cat "$FILE" >> "$OUTPUT_FILE"
    
    # Добавляем разделитель для удобства чтения
    echo -e "\n\n" >> "$OUTPUT_FILE"
done

echo "Содержимое всех .ts файлов сохранено в $OUTPUT_FILE"
