#!/usr/bin/env bash
set -euo pipefail

# Install all macOS-compatible benchmark toolchains in codework (parity sweep).
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

LANGUAGES=(
  acl2
  agda
  algol-68
  alloy
  ats
  bend-1
  c3
  clojure
  cobol
  common-lisp
  crystal
  cue
  d
  dart
  delphi
  dhall
  elixir
  erlang
  fennel
  forth
  fstar
  gleam
  grain
  groovy
  haskell
  haxe
  icon
  janet
  kcl
  koka
  minizinc
  moonbit
  nickel
  nim
  nushell
  ocaml
  pascal
  pkl
  pony
  postscript
  prolog
  promela
  r
  racket
  raku
  rescript
  rexx
  rocq
  scala
  scheme
  smt-lib
  spin
  standard-ml
  tlaplus
  tptp
  typst
  v
  vbnet
  why3
)

CSV="$(IFS=,; echo "${LANGUAGES[*]}")"
python3 "${SCRIPT_DIR}/install.py" --name "${CSV}" --yes --continue-on-error
