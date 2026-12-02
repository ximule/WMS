#!/usr/bin/env bash
set -euo pipefail

echo "[lint] Checking required directories and files for Lab 1..."
for path in README.md docs/architecture docs/adr evidence; do
  if [ ! -e "$path" ]; then
    echo "ERROR: Missing required path: $path" >&2
    exit 1
  fi
done

echo "[lint] Validating PlantUML syntax (.puml)..."
shopt -s nullglob
puml_files=(docs/architecture/*.puml)
if [ ${#puml_files[@]} -gt 0 ]; then
  java -Djava.awt.headless=true -Dplantuml.include.path="$(pwd)" -jar .tools/plantuml.jar -checkonly "${puml_files[@]}"
fi

cml_files=(docs/architecture/*.cml)
if [ ${#cml_files[@]} -gt 0 ]; then
  echo "[lint] Found CML files: ${cml_files[*]}"
fi

echo "[lint] OK"