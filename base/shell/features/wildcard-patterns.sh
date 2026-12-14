#!/bin/sh

middle() {
  IFS=, read -r _ second _ <<EOF
$1
EOF
  printf '%s\n' "$second"
}

middle "1,42,9"
middle "a,b,c"
