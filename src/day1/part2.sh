#!/usr/bin/env bash
set -o pipefail

declare -A array_numbers=()

counter=0
while IFS= read -r line; do
  echo "a line: $line"
  if (("$counter" < 1)); then
    array_numbers["$line"]=1
    ((counter++))
    continue
  fi

  for item in "${!array_numbers[@]}"; do
    if (("$item" == "$line")); then
      ((array_numbers["$item"] += 1))
      found=1
      break
    fi
  done

  if [[ -z "$found" ]]; then
    array_numbers["$line"]=1
  fi
  unset found

done <input.txt

mapfile -t top_three < <(
  for key in "${!array_numbers[@]}"; do
    echo "$key ${array_numbers["$key"]}"
    ((total_count *= array_numbers["$key"]))
  done | sort -k2 -n | head -n 3 | awk '{print $1}' # change here -n not -nr :)
)

total_count=1
for num in "${top_three[@]}"; do
  echo "Top key: $num"
  ((total_count *= num))
done

echo "$total_count"
