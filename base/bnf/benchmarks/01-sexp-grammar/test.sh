#!/bin/sh
set -eu

code_file="$1"

awk '
function extract_nonterminals(text, target,    working, token) {
  working = text
  gsub(/"([^"\\]|\\.)*"/, " ", working)
  while (match(working, /<[A-Za-z][A-Za-z0-9-]*>/)) {
    token = substr(working, RSTART + 1, RLENGTH - 2)
    target[token] = 1
    working = substr(working, RSTART + RLENGTH)
  }
}

/^[[:space:]]*$/ { next }

{
  if (match($0, /^[[:space:]]*<[A-Za-z][A-Za-z0-9-]*>[[:space:]]*::=/)) {
    lhs = substr($0, RSTART, RLENGTH)
    sub(/^[[:space:]]*</, "", lhs)
    sub(/>[[:space:]]*::=$/, "", lhs)
    defined[lhs] = 1
    rule_count++
    rhs = substr($0, RSTART + RLENGTH)
    extract_nonterminals(rhs, referenced)
  } else if (match($0, /^[[:space:]]*\|/)) {
    rhs = substr($0, RSTART + RLENGTH)
    extract_nonterminals(rhs, referenced)
  } else {
    printf "invalid bnf line %d: %s\n", NR, $0 > "/dev/stderr"
    exit 1
  }
}

END {
  if (!("program" in defined)) {
    print "missing start symbol <program>" > "/dev/stderr"
    exit 1
  }
  for (required_index = 1; required_index <= 4; required_index++) {
    required_names[1] = "expression"
    required_names[2] = "list-form"
    required_names[3] = "number"
    required_names[4] = "identifier"
    if (!(required_names[required_index] in defined)) {
      printf "missing required nonterminal <%s>\n", required_names[required_index] > "/dev/stderr"
      exit 1
    }
  }
  missing = 0
  for (name in referenced) {
    if (!(name in defined)) {
      printf "undefined nonterminal <%s>\n", name > "/dev/stderr"
      missing = 1
    }
  }
  if (missing) exit 1
  printf "status=pass grammar=bnf rules=%d\n", rule_count
}
' "$code_file"
