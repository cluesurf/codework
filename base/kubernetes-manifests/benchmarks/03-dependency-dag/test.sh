#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.yaml}"

yq -e 'select(document_index == 0) |
  .kind == "Job" and
  .metadata.annotations["dag.example.io/stage"] == "compile" and
  .metadata.annotations["dag.example.io/depends-on"] == "" and
  .metadata.annotations["dag.example.io/outputs"] == "build/app.bin"
' "$CODE_FILE" >/dev/null

yq -e 'select(document_index == 1) |
  .kind == "Job" and
  .metadata.annotations["dag.example.io/stage"] == "test" and
  .metadata.annotations["dag.example.io/depends-on"] == "compile" and
  (.metadata.annotations["dag.example.io/inputs"] | contains("build/app.bin")) and
  .metadata.annotations["dag.example.io/outputs"] == "build/test-report.json"
' "$CODE_FILE" >/dev/null

yq -e 'select(document_index == 2) |
  .kind == "Job" and
  .metadata.annotations["dag.example.io/stage"] == "package" and
  .metadata.annotations["dag.example.io/depends-on"] == "compile,test" and
  (.metadata.annotations["dag.example.io/inputs"] | contains("build/app.bin")) and
  (.metadata.annotations["dag.example.io/inputs"] | contains("build/test-report.json")) and
  .metadata.annotations["dag.example.io/outputs"] == "dist/service-1.0.0.tar.gz"
' "$CODE_FILE" >/dev/null

printf 'pass\n'
