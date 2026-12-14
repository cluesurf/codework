def prime_sieve (limit: i64) : (i64, i64, i64) =
  if limit < 2
  then (0i64, 0i64, 0i64)
  else
    let init = replicate (limit + 1) true
    let init = init with [0] = false
    let init = init with [1] = false
    let (sieved, _) =
      loop (arr, p) = (init, 2i64) while p * p <= limit do
        let is_p = arr[p]
        let arr' =
          if is_p
          then
            let start = p * p
            let k = (limit - start) / p + 1
            let idxs = map (\j -> start + j * p) (iota k)
            let vals = replicate k false
            in scatter arr idxs vals
          else arr
        in (arr', p + 1)
    let primes = filter (\i -> sieved[i]) (iota (limit + 1))
    let count = length primes
    let last_prime = if count == 0 then 0 else primes[count - 1]
    let total = reduce (+) 0i64 primes
    in (count, last_prime, total)
