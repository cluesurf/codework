open util/integer

pred sumDoubled {
  let nums = 1 + 2 + 3 |
  let total = (sum n: nums | mul[n, 2]) |
    total = 12
}

run sumDoubled for 6 Int
