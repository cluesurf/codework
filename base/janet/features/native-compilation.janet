# Workaround: compile Janet-syntax C directly to native machine code via
# `spork/cjanet` (jpm install spork) and a C compiler:
#   janet hello.janet > hello.c && cc -O2 hello.c -o hello && ./hello
(use spork/cjanet)

(include <stdio.h>)

(function main [argc:int argv:**char] -> int
  (printf "Hello, Ada!\n")
  (return 0))
