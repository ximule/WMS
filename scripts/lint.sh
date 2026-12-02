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

echo "[lint] Validating Context Mapper DSL (.cml)..."
cml_files=(docs/architecture/*.cml)
if [ ${#cml_files[@]} -gt 0 ]; then
  for cml in "${cml_files[@]}"; do
    grep -q "ContextMap " "$cml" || { echo "ERROR: Missing ContextMap declaration in $cml" >&2; exit 1; }
    grep -q "BoundedContext " "$cml" || { echo "ERROR: Missing BoundedContext declaration in $cml" >&2; exit 1; }
    open_braces=$(grep -o "{" "$cml" | wc -l)
    close_braces=$(grep -o "}" "$cml" | wc -l)
    if [ "$open_braces" -ne "$close_braces" ]; then
      echo "ERROR: Unbalanced braces in $cml ($open_braces != $close_braces)" >&2
      exit 1
    fi
    echo "[lint] CML valid: $cml"
  done
fi

echo "[lint] OK"