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
  if (!("json" in defined)) {
    print "missing start symbol <json>" > "/dev/stderr"
    exit 1
  }
  required_names[1] = "value"
  required_names[2] = "object"
  required_names[3] = "array"
  required_names[4] = "string"
  required_names[5] = "number"
  for (required_index = 1; required_index <= 5; required_index++) {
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
