#!/bin/sh

eval_expr() {
  expression=$1
  eval "result=\$(($expression))"
  printf '%s\n' "$result"
}

eval_expr "6 * 7"
eval_expr "10 + 5 * 2"
