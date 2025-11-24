# #!/bin/bash
# set -euo pipefail

# if (( $# != 6 )); then
#     echo "Error: enter 6 arguments"
#     exit 1
# fi

# absolute_path=$1
# if [[ -d "$absolute_path" ]]; then
#     cd "$absolute_path"
#     # echo "Перешли в папку - $absolute_path"
# else
#     echo "Error: No such file or directory" 
#     exit 1
# fi

# folder_count=$2
# [[ "$folder_count" =~ ^[0-9]+$ ]] || { echo "Error: enter a number"; exit 1; }
# (( folder_count > 0 )) || { echo "Error: enter a number greater than zero"; exit 1; }

folder_name=$3
[[ "$folder_name"  =~ ^[a-zA-Z]+$ ]] || { echo "Error: enter letters only"; exit 1; } 
(( ${#folder_name} <= 7 )) || { echo "Error: max 7 letters"; exit 1; }

# file_count=$4
# [[ "$file_count" =~ ^[0-9]+$ ]] || { echo "Error: enter a number"; exit 1; }
# (( file_count > 0 )) || { echo "Error: enter a number greater than zero"; exit 1; }

# file_name=$5
# base="${file_name%%.*}"
# if [[ -z "$base" ]]; then
#     echo "Error: file name must contain non-empty name before extension (e.g. 'name.txt')"
#     exit 1
# fi
# end="${file_name##*.}"
# if [[ -z "$end" ]]; then
#     echo "Error: file name must contain non-empty name before extension (e.g. 'name.txt')"
#     exit 1
# fi
# [[ "$file_name"  =~ ^[a-zA-Z.]+$ ]] || { echo "Error: enter letters only"; exit 1; } 
# (( ${#base} <= 7 )) || { echo "Error: max 7 letters before extension"; exit 1; }
# (( ${#end} <= 3 )) || { echo "Error: max 3 letters in extension"; exit 1; }

# file_size=$6
# num=${file_size%kb}
# [[ "$file_size" =~ ^[0-9]+kb$ ]] || { echo "Error: enter a number +kb"; exit 1; }
# (( num >= 1 && num <= 100 )) || { echo "Error: file size must be between 1 and 100kb "; exit 1; }


unique=""
for (( i=0; i<${#folder_name}; i++ )); do 
    ch=${folder_name:$i:1}
    [[ "$unique" == *"$ch"* ]] || unique+="$ch"
done
echo "$unique"
# unique_file=""
# for (( i=0; i<${#base}; i++ )); do
#     ch=${base:$i:1}
#     [[ "$unique_file" == *"$ch"* ]] || unique_file+="$ch"
# done

# if (( ${#unique} == 1 )); then
#     unique="${folder_name}${folder_name}"
# fi

# date_part="$(date +_%y%m%d)"
# cd "$absolute_path"
# log_file="$absolute_path/creation_log.txt"
# echo "== Запуск скрипта: $(date) == " >> "$log_file"


# n=${#unique}
# f_count=${#unique_file}
# for ((j=0;j<n;j++)); do counts[j]=2; done
# for ((k=0;k<f_count;k++)); do counts_file[k]=2; done


# for ((i=0;i<folder_count;i++)); do
#     # увеличиваем по кругу: на шаге i прибавляем к букве с индексом (i % n)
#     idx=$(( i % n ))
#     counts[$idx]=$(( counts[$idx] + 1 ))
#     # строим имя: для каждой буквы повторяем counts[j] раз
#     folder_base=""
#     for ((j=0;j<n;j++)); do
#         free_gb=$(df / | tail -1 | awk '{print int($4/1024/1024)}')
#         (( free_gb < 1)) && { echo "Ошибка память меньше 1 гб"; break ; }

#         ch="${unique:$j:1}"
#         c=${counts[j]}

#         # способ повторить символ c раз (без внешних утилит):
#         printf -v part '%*s' "$c" ''          # part: c пробелов
#         part=${part// /$ch}                   # заменяем пробелы1 на символ
#         folder_base+="$part"
#     done

#     folder_name="${folder_base}_${date_part}"
#     mkdir -p "$absolute_path/$folder_name" 
#     echo "DIR | $folder_name | $(date)" >> "$log_file"
#     for (( f=0; f<file_count; f++ )); do 
#         free_gb=$(df / | tail -1 | awk '{print int($4/1024/1024)}')
#         (( free_gb < 1)) && { echo "Ошибка память меньше 1 ГБ"; break; }
#         fidx=$(( f % f_count ))
#         counts_file[$fidx]=$(( counts_file[$fidx] + 1 ))

#         file_base=""
#         for ((j=0; j<f_count; j++)); do
#             ch="${unique_file:$j:1}"
#             c=${counts_file[j]}
#             printf -v part '%*s' "$c" ''          # part: c пробелов
#             part=${part// /$ch}                   # заменяем пробелы1 на символ
#             file_base+="$part"
#         done
    
#     file_name="${file_base}_${date_part}.${end}"
#     file_path="$absolute_path/$folder_name/$file_name"
#     fallocate -l "${num}kb" "$file_path"
#     echo "FILE | $file_path | $(date) | size=${num}K" >> "$log_file"



#     done
# done
# echo "== Конец скрипта: $(date) == " >> "$log_file"
