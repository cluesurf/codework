import std/[os, strutils]
import ./code

proc main() =
  let limit = if paramCount() >= 1: parseInt(paramStr(1)) else: 1_000_000
  let (count, lastPrime, total) = sievePrimes(limit)
  echo $count & " " & $lastPrime & " " & $total

main()
