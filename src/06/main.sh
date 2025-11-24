#!/bin/bash
# goaccess_monitor.sh — анализ логов nginx с помощью GoAccess

if [ $# -ne 1 ]; then
    echo "Ошибка: нужен один параметр (1–4)"
    exit 1
fi

option=$1
log_dir="../04"
log_files=($log_dir/nginx_log_day_*.log)

if [ ${#log_files[@]} -eq 0 ]; then
    echo "Логи не найдены!"
    exit 1
fi

case $option in
    1)
        echo "== Все записи, отсортированные по коду ответа =="
        goaccess "${log_files[@]}" \ 
            --log-format=COMBINED \
            --date-format=%d/%b/%Y \
            --time-format=%H:%M:%S \
            -o report.html
        xdg-open report.html
        ;;
    2)
        echo "== Все уникальные IP =="
        awk '{print $1}' "${log_files[@]}" | sort | uniq
        ;;
    3)
        echo "== Все запросы с ошибками (код 4xx или 5xx) =="
        awk '$9 ~ /^[45][0-9][0-9]$/ {print}' "${log_files[@]}"
        ;;
    4)
        echo "== Все уникальные IP среди ошибочных запросов =="
        awk '$9 ~ /^[45][0-9][0-9]$/ {print $1}' "${log_files[@]}" | sort | uniq
        ;;
    *)
        echo "Ошибка: параметр должен быть 1, 2, 3 или 4"
        exit 1
        ;;
esac
