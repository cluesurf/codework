#!/bin/sh
# Lint with ShellCheck: shellcheck official-static-linter.sh
# Reports SC2034 for unused variables and flags redundant boolean tests.

check_flag() {
  flag=$1
  # ShellCheck warns if temp=5 is unused (SC2034) or if [ "$flag" = true ]
  # is written redundantly instead of a direct status check.
  if [ "$flag" = "true" ]; then
    printf 'enabled\n'
  fi
}

check_flag "true"
