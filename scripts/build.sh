#!/usr/bin/env bash
set -euo pipefail

echo "[build] Rendering PlantUML diagrams to evidence/..."
mkdir -p evidence
shopt -s nullglob
puml_files=(docs/architecture/*.puml)
if [ ${#puml_files[@]} -gt 0 ]; then
  java -Djava.awt.headless=true -jar .tools/plantuml.jar -tpng -o "../../evidence" "${puml_files[@]}" < /dev/null
  java -Djava.awt.headless=true -jar .tools/plantuml.jar -tsvg -o "../../evidence" "${puml_files[@]}" < /dev/null
else
  echo "[build] No .puml files found yet in docs/architecture/"
fi

echo "[build] Done"