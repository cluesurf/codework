import std/[os, strutils]
import ./code

proc main() =
  let requested = if paramCount() >= 1: parseInt(paramStr(1)) else: 14
  for line in runBinaryTrees(requested):
    echo line

main()
