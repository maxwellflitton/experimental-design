#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
out="src/img/diagrams"
mkdir -p "$out"

shopt -s nullglob
for src in diagrams/*.dot; do
  name="$(basename "${src%.dot}")"
  dot -Tpng -Gdpi=160 "$src" -o "$out/$name.png"
  echo "rendered $out/$name.png"
done
