#!/bin/bash
# generate_nginx_logs.sh
# Скрипт генерирует 5 файлов логов Nginx в combined формате, каждый файл за один день
# Каждый лог содержит от 100 до 1000 случайных записей

# Список кодов ответа и их значения:
# 200 - OK
# 201 - Created
# 400 - Bad Request
# 401 - Unauthorized
# 403 - Forbidden
# 404 - Not Found
# 500 - Internal Server Error
# 501 - Not Implemented
# 502 - Bad Gateway
# 503 - Service Unavailable

# Методы HTTP-запросов
methods=("GET" "POST" "PUT" "PATCH" "DELETE")
#добавить проверку на аргументы!!!!!!!!!!!!!!!
# Коды ответа
codes=(200 201 400 401 403 404 500 501 502 503)

# User Agents
agents=(
"Mozilla/5.0 (Windows NT 10.0; Win64; x64)"
"Google Chrome/115.0"
"Opera/88.0"
"Safari/605.1"
"Internet Explorer/11.0"
"Microsoft Edge/115.0"
"Crawler and bot"
"Library and net tool"
)

# Функция генерации случайного IP
random_ip() {
    echo "$((RANDOM % 256)).$((RANDOM % 256)).$((RANDOM % 256)).$((RANDOM % 256))"
}

# Функция генерации случайного URL
random_url() {
    paths=("home" "about" "contact" "products" "services" "login" "signup" "blog" "api/data")
    echo "/${paths[RANDOM % ${#paths[@]}]}/item$((RANDOM % 1000))"
}

# Генерация логов
for i in {1..5}; do
    log_file="nginx_log_day_$i.log"
    # Выбираем случайное количество записей от 100 до 1000
    num_lines=$((RANDOM % 901 + 100))

    # Выбираем дату для лога, например последние 5 дней
    log_date=$(date -d "$((5-i)) days ago" "+%d/%b/%Y")

    echo "Создаём файл $log_file с $num_lines записями за $log_date"

    current_time=0  # секунды с начала дня

    for ((j=1;j<=num_lines;j++)); do
        # Генерация времени, увеличивающегося по каждой записи
        current_time=$((current_time + RANDOM % 60 + 1)) # увеличиваем на 1-60 секунд
        hh=$(printf "%02d" $((current_time / 3600 % 24)))
        mm=$(printf "%02d" $((current_time / 60 % 60)))
        ss=$(printf "%02d" $((current_time % 60)))
        timestamp="$hh:$mm:$ss"

        ip=$(random_ip)
        method=${methods[RANDOM % ${#methods[@]}]}
        code=${codes[RANDOM % ${#codes[@]}]}
        url=$(random_url)
        agent=${agents[RANDOM % ${#agents[@]}]}

        # Combined log format: 
        # $remote_addr - $remote_user [$time_local] "$request" $status $body_bytes_sent "$http_referer" "$http_user_agent"
        # Мы упрощаем: "-" для remote_user и referer
        echo "$ip - - [$log_date:$timestamp +0000] \"$method $url HTTP/1.1\" $code $((RANDOM % 5000 + 200)) \"-\" \"$agent\"" >> "$log_file"
    done
done

echo "Генерация логов завершена."
