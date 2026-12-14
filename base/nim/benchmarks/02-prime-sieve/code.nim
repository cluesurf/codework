proc sievePrimes*(limit: int): tuple[count, lastPrime, total: int64] =
  if limit < 2:
    return (0'i64, 0'i64, 0'i64)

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

  (count, lastPrime, total)
