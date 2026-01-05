#!/bin/bash

LOG="access.log"
REPORT="report.txt"

# 1. Общее количество запросов
total_requests=$(wc -l < "$LOG")

# 2. Количество уникальных IP-адресов (строго с использованием awk)
unique_ips=$(awk '{print $1}' "$LOG" | sort | uniq | wc -l)

# 3. Количество запросов по методам (строго с использованием awk)
# Извлекаем метод из строки запроса (например, GET, POST)
get_count=$(awk -F'"' '{print $2}' "$LOG" | awk '{print $1}' | grep -c "^GET$")
post_count=$(awk -F'"' '{print $2}' "$LOG" | awk '{print $1}' | grep -c "^POST$")
# Для других методов можно добавить аналогично

# 4. Самый популярный URL (строго с использованием awk)
# Извлекаем URL (второе слово в кавычках)
most_popular_url=$(awk -F'"' '{print $2}' "$LOG" | awk '{print $2}' | sort | uniq -c | sort -nr | head -1)
url_count=$(echo "$most_popular_url" | awk '{print $1}')
url=$(echo "$most_popular_url" | awk '{print $2}')

# 5. Создание отчета
cat <<EOL > "$REPORT"

Отчет о логе веб-сервера
===========================

Общее количество запросов: $total_requests

Количество уникальных IP-адресов: $unique_ips

Количество запросов по методам:
${get_count} GET
${post_count} POST

Самый популярный URL: $url_count $url

EOL

echo "Отчет сохранен в файл $REPORT"
