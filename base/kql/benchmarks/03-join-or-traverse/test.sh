#!/bin/sh
set -eu

code_file="$1"
script_file="${TMPDIR:-/tmp}/codework-kql-03-$$.kql"

{
  cat <<'EOF'
let Machines = datatable(
  machine_id: string,
  host: string,
  architecture: string,
  cpu_count: int,
  operating_system: string
) [
  "m-arm64", "host-arm64", "aarch64", 12, "macos",
  "m-x64", "host-x64", "x86_64", 16, "linux"
];
let LanguageMachines = datatable(language: string, machine_id: string) [
  "c", "m-arm64",
  "rust", "m-arm64",
  "term", "m-arm64",
  "go", "m-x64"
];
let Languages = datatable(language: string) [
  "term", "rust", "typescript", "llvm", "node", "c", "libc", "go"
];
let LanguageDependencies = datatable(source_language: string, target_language: string) [
  "term", "rust",
  "term", "typescript",
  "rust", "llvm",
  "typescript", "node",
  "llvm", "libc",
  "node", "libc",
  "c", "libc"
];
EOF
  cat "$code_file"
} > "$script_file"

kusto-cli -script:"$script_file"
