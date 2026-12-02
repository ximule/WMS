#!/usr/bin/env bash
set -euo pipefail

echo "[build] Rendering PlantUML diagrams to evidence/..."
mkdir -p evidence
shopt -s nullglob
puml_files=(docs/architecture/*.puml)
if [ ${#puml_files[@]} -gt 0 ]; then
  java -Djava.awt.headless=true -Dplantuml.include.path="$(pwd)" -jar .tools/plantuml.jar -tpng -o "$(pwd)/evidence" "${puml_files[@]}"
  java -Djava.awt.headless=true -Dplantuml.include.path="$(pwd)" -jar .tools/plantuml.jar -tsvg -o "$(pwd)/evidence" "${puml_files[@]}"
else
  echo "[build] No .puml files found yet in docs/architecture/"
fi

echo "[build] Done"