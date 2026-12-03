#!/usr/bin/env bash
set -o pipefail

declare -A map

counter=0
while IFS= read -r line; do
  [[ -z "$line" ]] && continue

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

        for ((l = r + 1; l < rows; l++)); do
          if [[ "${map[$l, $j]}" == "#" ]]; then
            dr=$((l - r))
            dc=$((j - c))
            new_col=$((j - dr))
            for ((h = l + 1; h < rows; h++)); do
              if ((h == l + dc)) && [[ "${map[$h, $new_col]}" == "#" ]]; then
                new_row=$((r + dc))
                for ((f = 0; f < c; f++)); do
                  if ((f == c - dr)) && [[ "${map[$new_row, $f]}" == "#" ]]; then
                    ((box_number++))
                  fi
                done
              fi
            done
          fi
        done
      done

    fi

  done
done

echo "box number: $box_number"
