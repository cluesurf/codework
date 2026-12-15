#!/usr/bin/env bash
set -euo pipefail

# Install macOS-compatible Wave-200 benchmark toolchains (ancient classics,
# domain packs, and modern languages) via Homebrew / Cargo / npm / pip.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

LANGUAGES=(
  # Ancient & Historic Classics (<= 1995)
  algol-60
  apl
  awk
  bc
  bison
  c-shell
  datalog
  dc
  fasm
  flex
  gas
  intercal
  latex
  lisp
  logo
  m4
  make
  matlab
  metamath
  modula-2
  nasm
  sed
  shell
  smalltalk
  snobol
  sql
  tcl
  verilog
  vhdl
  yasm

  # Modern & Domain-Pack Toolchains
  antlr
  asciidoc
  capnproto
  cmake
  csv
  flatbuffers
  gdscript
  graphql
  hcl
  idris-2
  inko
  jq
  json5
  jsonc
  jsonnet
  less
  luau
  markdown
  menhir
  meson
  micropython
  nix
  protobuf
  regex
  roc
  sass
  scss
  sparql
  starlark
  systemverilog
  terraform-hcl
  thrift
  toml
  tree-sitter
  uiua
  xml
  xpath
  xquery
  xslt
  yaml
)

CSV="$(IFS=,; echo "${LANGUAGES[*]}")"
python3 "${SCRIPT_DIR}/install.py" --name "${CSV}" --yes --continue-on-error
