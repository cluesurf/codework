SievePrimes ← (
  ⨬(
    limit ← .
    sieve ← ⍜(↙2|×0) ▽ +1 limit 1
    # Loop p from 2 while p*p <= limit marking multiples as 0
    2 sieve
    ⍢(
      ⊃(
        p ← .
        s ← ∶
        ⨬(
          s
        | step ← p
          start ← × p p
          count ← +1 ⌊ ÷ step - start limit
          idxs ← + start × step ⇡ count
          ⍜(⊏ idxs|×0) s
        ) ⊡ p s
      | +1
      )
    | ≤ limit × . .
    )
    ◌
    primes ← ⊚
    [⧻. ⊣. /+.] primes
  | [0 0 0]
  ) <2 .
)
