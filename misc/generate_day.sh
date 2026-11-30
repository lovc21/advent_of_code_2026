#!/usr/bin/env bash

set -o pipefail

number="${1:-}"
if [ -z "$number" ]; then
  read -p 'Enter day: ' number
fi

dir="day$number"

cd src || exit 1
mkdir -p "$dir" || exit 1
cd "$dir" || exit 1

touch input.txt part1.sh

cat >part1.sh <<'EOF'
#!/usr/bin/env bash
set -o pipefail

while IFS= read -r line; do
  echo "a line: $line"
done < input.txt
EOF

cp part1.sh part2.sh

chmod +x part1.sh part2.sh
