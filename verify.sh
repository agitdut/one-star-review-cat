#!/bin/sh
# Repo verification for one-star-review-cat: run the entrypoint twice and
# check the gate (UTF-8 text, 1..130 chars, not only white space) plus
# determinism. Exits non-zero on any failure.
set -eu
cd "$(dirname "$0")"

OUT1=$(mktemp -d)/entry.txt
OUT2=$(mktemp -d)/entry.txt

OUTPUT_PATH="$OUT1" node main.ts
OUTPUT_PATH="$OUT2" node main.ts

if ! cmp -s "$OUT1" "$OUT2"; then
  echo "FAIL: runs are not deterministic"
  exit 1
fi

node -e '
const fs = require("node:fs");
const text = fs.readFileSync(process.argv[1], "utf8");
if (text.length < 1 || text.length > 130) {
  console.error(`FAIL: ${text.length} chars, gate is 1..130`);
  process.exit(1);
}
if (text.trim().length === 0) {
  console.error("FAIL: entry is only white space");
  process.exit(1);
}
if (text.endsWith("\n")) {
  console.error("FAIL: trailing newline counts toward the 130-char gate");
  process.exit(1);
}
console.log(`OK: ${text.length} chars, ${text.split(/\s+/).length} words, deterministic`);
console.log(text);
' "$OUT1"
