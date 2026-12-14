pub fun sieve(limit : int) : <div,exn> (int, int, int)
  if limit < 2 then
    return (0, 0, 0)

  var is-prime := vector(limit + 1, True)
  is-prime[0] := False
  is-prime[1] := False

  var p := 2
  var m := 0
  while { p * p <= limit }
    if is-prime[p] then
      m := p * p
      while { m <= limit }
        is-prime[m] := False
        m := m + p
    p := p + 1

  var count := 0
  var last-prime := 0
  var total-sum := 0
  for(2, limit) fn(i)
    if is-prime[i] then
      count := count + 1
      last-prime := i
      total-sum := total-sum + i

  (count, last-prime, total-sum)
