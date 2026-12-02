#!/usr/bin/env bash
set -o pipefail

path="roygbvroygbv"

IFS= read -r line <input.txt

echo $line

total_count=0
last_idx=$((${#line} - 1))

for ((i = 0; i < ${#line}; i++)); do
  char1="${line:i:1}"
  char2="${line:i+1:1}"

  if ((i == last_idx)); then
    echo "Found the last character $char1 stopping"
    break
  fi

  echo "Looking for the distance between $char1 and $char2"
  local_count=0
  for ((j = 0; j < ${#path}; j++)); do
    index="${path:j:1}"
    if [[ "$index" == "$char2" && "$local_count" -ne 0 ]]; then
      break
    elif [[ "$index" == "$char1" && "$local_count" -eq 0 ]]; then
      ((local_count++))
      echo $index

    elif [[ "$local_count" -ne 0 ]]; then
      echo $index
      ((local_count++))
    fi
  done
  echo $local_count
  ((total_count += $local_count))
done
echo $total_count
