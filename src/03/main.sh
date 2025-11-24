#!/bin/bash
source <(grep '^log_file' ../02/main.sh)
# echo "$log_file"

if (( $# != 1 )); then
    echo "Error: enter 1 arguments 
    1. По лог файлу 
    2. По дате и времени создания 
    3. По маске имени (т. е. символы, нижнее подчёркивание и дата)."
    exit 1
fi


case $1 in
    1)
        echo "Выбран способ очистки: по лог-файлу"

        if [ ! -f "$log_file" ]; then
            echo "Ошибка: лог-файл $log_file не найден"
            exit 1
        fi

        # читаем лог построчно
        while IFS='|' read -r type path rest; do
            # убираем пробелы в начале и конце пути
            path=$(echo "$path" | xargs)

            if [ "$type" == "FILE " ] && [ -f "$path" ]; then
                echo "Удаляем файл: $path"
                rm -f "$path"
            elif [ "$type" == "DIR " ] && [ -d "$path" ]; then
                echo "Удаляем директорию: $path"
                rm -rf "$path"
            fi
        done < "$log_file"

        echo "Очистка по лог-файлу завершена."
    ;;


   2)   
   #подправить!!!!!!!!!!!!!!!!!!!!!!
        echo "Выбран способ очистки: по дате и времени создания"

        if [ ! -f "$log_file" ]; then
            echo "Ошибка: лог-файл $log_file не найден"
            exit 1
        fi

        echo "Введите дату начала (YYYY-MM-DD HH:MM):"
        read start
        echo "Введите дату конца (YYYY-MM-DD HH:MM):"
        read end

        start_sec=$(date -d "$start" +%s)
        end_sec=$(date -d "$end" +%s)

        while IFS='|' read -r type path log_date rest; do
            path=$(echo "$path" | xargs)
            log_date=$(echo "$log_date" | xargs)
            log_sec=$(date -d "$log_date" +%s)

            if (( log_sec >= start_sec && log_sec <= end_sec )); then
                if [ "$type" == "FILE " ] && [ -f "$path" ]; then
                    echo "Удаляем файл: $path"
                    rm -f "$path"
                elif [ "$type" == "DIR " ] && [ -d "$path" ]; then
                    echo "Удаляем директорию: $path"
                    rm -rf "$path"
                fi
            fi
        done < "$log_file"

        echo "Очистка по дате завершена."
;;
    3)
        echo "Выбран способ очистки: по маске имени"

        if [ ! -f "$log_file" ]; then
            echo "Ошибка: лог-файл $log_file не найден"
            exit 1
        fi

        echo "Введите маску имени для удаления (например: 'aaaa__251019'):"
        read mask

        while IFS='|' read -r type path rest; do
            path=$(echo "$path" | xargs)
            if [[ "$path" == *"$mask"* ]]; then
                if [ "$type" == "FILE " ] && [ -f "$path" ]; then
                    echo "Удаляем файл: $path"
                    rm -f "$path"
                elif [ "$type" == "DIR " ] && [ -d "$path" ]; then
                    echo "Удаляем директорию: $path"
                    rm -rf "$path"
                fi
            fi
        done < "$log_file"

        echo "Очистка по маске имени завершена."
    ;;

esac
