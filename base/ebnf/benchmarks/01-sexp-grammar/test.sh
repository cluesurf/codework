#!/bin/sh
set -eu

code_file="$1"

awk '
BEGIN {
  full_text = ""
}
{
  full_text = full_text $0 "\n"
}
END {
  gsub(/\(\*([^*]|\*+[^*)])*\*+\)/, " ", full_text)

  in_double = 0
  in_single = 0
  escaped = 0
  current = ""
  statement_count = 0

  for (character_index = 1; character_index <= length(full_text); character_index++) {
    character = substr(full_text, character_index, 1)
    if (escaped) {
      current = current character
      escaped = 0
      continue
    }
    if ((in_double || in_single) && character == "\\") {
      current = current character
      escaped = 1
      continue
    }
    if (!in_single && character == "\"") {
      in_double = !in_double
      current = current character
      continue
    }
    if (!in_double && character == "\x27") {
      in_single = !in_single
      current = current character
      continue
    }
    if (!in_double && !in_single && character == ";") {
      statement_count++
      statements[statement_count] = current
      current = ""
    } else {
      current = current character
    }
  }

  if (in_double || in_single) {
    print "unterminated string literal in ebnf grammar" > "/dev/stderr"
    exit 1
  }
  gsub(/^[[:space:]]+|[[:space:]]+$/, "", current)
  if (current != "") {
    printf "missing semicolon terminator at end of ebnf grammar: %s\n", current > "/dev/stderr"
    exit 1
  }

  rule_count = 0
  for (statement_index = 1; statement_index <= statement_count; statement_index++) {
    block = statements[statement_index]
    gsub(/^[[:space:]]+|[[:space:]]+$/, "", block)
    if (block == "") continue

    equals_position = index(block, "=")
    if (equals_position == 0) {
      printf "missing = in ebnf production: %s\n", block > "/dev/stderr"
      exit 1
    }
    lhs = substr(block, 1, equals_position - 1)
    gsub(/^[[:space:]]+|[[:space:]]+$/, "", lhs)
    if (lhs !~ /^[a-z][a-z0-9_]*$/) {
      printf "invalid meta-identifier: %s\n", lhs > "/dev/stderr"
      exit 1
    }
    defined[lhs] = 1
    rule_count++

    rhs = substr(block, equals_position + 1)
    gsub(/"([^"\\]|\\.)*"/, " ", rhs)
    gsub(/\x27([^\x27\\]|\\.)*\x27/, " ", rhs)

    parens = 0; brackets = 0; braces = 0
    for (rhs_index = 1; rhs_index <= length(rhs); rhs_index++) {
      symbol = substr(rhs, rhs_index, 1)
      if (symbol == "(") parens++
      else if (symbol == ")") parens--
      else if (symbol == "[") brackets++
      else if (symbol == "]") brackets--
      else if (symbol == "{") braces++
      else if (symbol == "}") braces--
      if (parens < 0 || brackets < 0 || braces < 0) {
        printf "unbalanced delimiter in rule %s\n", lhs > "/dev/stderr"
        exit 1
      }
    }
    if (parens != 0 || brackets != 0 || braces != 0) {
      printf "unclosed delimiter in rule %s\n", lhs > "/dev/stderr"
      exit 1
    }

    working = rhs
    while (match(working, /[a-z][a-z0-9_]*/)) {
      name = substr(working, RSTART, RLENGTH)
      referenced[name] = 1
      working = substr(working, RSTART + RLENGTH)
    }
  }

  if (!("program" in defined)) {
    print "missing start rule program" > "/dev/stderr"
    exit 1
  }
  missing = 0
  for (name in referenced) {
    if (!(name in defined)) {
      printf "undefined meta-identifier %s\n", name > "/dev/stderr"
      missing = 1
    }
  }
  if (missing) exit 1
  printf "status=pass grammar=ebnf rules=%d\n", rule_count
}
' "$code_file"
