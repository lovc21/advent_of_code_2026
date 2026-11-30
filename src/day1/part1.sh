#!/usr/bin/env bash
set -o pipefail

while IFS= read -r line; do
  echo "a line: $line"
done < input.txt
