#!/usr/bin/env bash
set -o pipefail

declare -A map

counter=0
while IFS= read -r line; do
  [[ -z "$line" ]] && continue

  echo "$line"
  for ((i = 0; i < ${#line}; i++)); do
    map[$counter, $i]="${line:i:1}"
  done
  ((counter++))
  cols=${#line}
done <input.txt
rows=$counter

box_number=0
for ((r = 0; r < rows; r++)); do
  for ((c = 0; c < cols; c++)); do

    if [[ "${map[$r, $c]}" == "#" && $c -lt $((cols - 1)) ]]; then
      for ((j = c + 1; j < cols; j++)); do
        if [[ "${map[$r, $j]}" == "#" ]]; then
          distance=$((j - c))

          target_r=$((r + distance))
          if [[ "${map[$target_r, $c]}" == "#" && "${map[$target_r, $j]}" == "#" ]]; then
            ((box_number++))
          fi
        fi
      done

    fi

  done
done

echo $box_number
