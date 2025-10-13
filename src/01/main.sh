#!/bin/bash
# set -euo pipefail

if (( $# != 6 )); then
    echo "Error: enter 6 arguments"
    exit 1
fi

absolute_path=$1
if [[ -d "$absolute_path" ]]; then
    cd "$absolute_path"
    # echo "Перешли в папку - $absolute_path"
else
    echo "Error: No such file or directory" 
    exit 1
fi

folder_count=$2
[[ "$folder_count" =~ ^[0-9]+$ ]] || { echo "Error: enter a number"; exit 1; }
(( folder_count > 0 )) || { echo "Error: enter a number greater than zero"; exit 1; }

folder_name=$3
[[ "$folder_name"  =~ ^[a-zA-Z]+$ ]] || { echo "Error: enter letters only"; exit 1; } 
(( ${#folder_name} <= 7 )) || { echo "Error: max 7 letters"; exit 1; }

file_count=$4
[[ "$file_count" =~ ^[0-9]+$ ]] || { echo "Error: enter a number"; exit 1; }
(( file_count > 0 )) || { echo "Error: enter a number greater than zero"; exit 1; }

file_name=$5
base="${file_name%%.*}"
end="${file_name##*.}"
[[ "$file_name"  =~ ^[a-zA-Z.]+$ ]] || { echo "Error: enter letters only"; exit 1; } 
(( ${#base} <= 7 )) || { echo "Error: max 7 letters before extension"; exit 1; }
(( ${#end} <= 3 )) || { echo "Error: max 3 letters in extension"; exit 1; }

file_size=$6
num=${file_size%kb}
[[ "$file_size" =~ ^[0-9]+kb$ ]] || { echo "Error: enter a number +kb"; exit 1; }
(( num >= 1 && num <= 100 )) || { echo "Error: file size must be between 1 and 100kb "; exit 1; }


unique=""
for (( i=0; i<${#folder_name}; i++ )); do 
    ch=${folder_name:i:1}
    [[ "$unique" == *"$ch"* ]] || unique+="$ch"

done
if (( ${#unique} == 1 )); then
    unique="${folder_name}${folder_name}"
fi
name=""
for (( i=0; i<${#unique}; i++)); do
    ch=${unique:i:1}
    name+="$ch$ch"
done 

data="$(date +_%y%m%d)"
echo "$data"

