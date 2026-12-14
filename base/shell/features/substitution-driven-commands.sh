#!/bin/sh

run_operation() {
  command_word="expr"
  operator="$1"
  "$command_word" 6 "$operator" 7
}

run_operation "+"
run_operation "*"
