#!/bin/bash
# usage: ./til.sh "aaj maine kya seekha"
cd "$(dirname "$0")" || exit 1
if [ -z "$1" ]; then
  echo "Likho kya seekha: ./til.sh \"aaj ka note\""
  exit 1
fi
echo "- $(date +%F): $1" >> NOTES.md
git add NOTES.md
git commit -m "TIL: $1"
git push
