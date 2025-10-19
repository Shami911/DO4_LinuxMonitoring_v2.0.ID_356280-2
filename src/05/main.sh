#!/bin/bash
# nginx_monitor.sh
# Скрипт анализирует nginx логи из ../04
# Использование: ./nginx_monitor.sh <option>
# option:
# 1 - вывод всех записей, отсортированных по коду ответа
# 2 - вывод всех уникальных IP
# 3 - вывод всех запросов с ошибками (код ответа 4xx или 5xx)
# 4 - вывод всех уникальных IP среди ошибочных запросов

if [ $# -ne 1 ]; then
    echo "Ошибка: нужен один параметр (1-4)"
    exit 1
fi

option=$1
log_dir="../04"  # директория с логами

# Находим все файлы логов nginx в log_dir
log_files=$(ls "$log_dir"/nginx_log_day_*.log 2>/dev/null)

if [ -z "$log_files" ]; then
    echo "Ошибка: файлы логов не найдены в $log_dir"
    exit 1
fi

case $option in
1)
    echo "== Все записи, отсортированные по коду ответа =="
    awk '{print $0, $9}' $log_files | sort -k2,2 | awk '{$NF=""; print $0}'
    ;;
2)
    echo "== Все уникальные IP =="
    awk '{print $1}' $log_files | sort | uniq
    ;;
3)
    echo "== Все запросы с ошибками (код 4xx или 5xx) =="
    awk '$9 ~ /^[45][0-9][0-9]$/ {print $0}' $log_files
    ;;
4)
    echo "== Все уникальные IP среди ошибочных запросов =="
    awk '$9 ~ /^[45][0-9][0-9]$/ {print $1}' $log_files | sort | uniq
    ;;
*)
    echo "Ошибка: параметр должен быть 1, 2, 3 или 4"
    exit 1
    ;;
esac
