import std/[os, strutils]

proc main() =
  let limit = if paramCount() >= 1: parseInt(paramStr(1)) else: 1_000_000

  if limit < 2:
    echo "0 0 0"
    return

  var isPrime = newSeq[bool](limit + 1)
  for i in 2..limit:
    isPrime[i] = true

  var p = 2
  while p * p <= limit:
    if isPrime[p]:
      var m = p * p
      while m <= limit:
        isPrime[m] = false
        m += p
    inc p

  var count: int64 = 0
  var lastPrime: int64 = 0
  var total: int64 = 0

  for i in 2..limit:
    if isPrime[i]:
      inc count
      lastPrime = int64(i)
      total += int64(i)

  echo $count & " " & $lastPrime & " " & $total

main()
