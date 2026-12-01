#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || -z "$1" ]]; then
  echo "Usage: $0 <prefix>" >&2
  exit 1
fi

prefix="$1"
len=${#prefix}

shopt -s nullglob

for file in "$prefix"*; do
  new_name="${file:len}"

  if [[ -z "$new_name" ]]; then
    echo "Skipping: $file (empty name after removing prefix)" >&2
    continue
  fi

  if [[ -e "$new_name" ]]; then
    echo "Skipping: $file -> $new_name (target already exists)" >&2
  else
    mv -- "$file" "$new_name" || echo "Error: could not rename $file" >&2
  fi
done

shopt -u nullglob
