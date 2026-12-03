#!/bin/sh
for dir in .next/static/chunks .next/server/chunks .next/server/edge/chunks; do
  total=$(find "$dir" -name '*.js' | wc -l | tr -d ' ')
  missing=$(find "$dir" -name '*.js' -exec grep -L 'debugId=' {} + | wc -l | tr -d ' ')
  echo "$dir: $missing of $total JS files have no debugId"
done
