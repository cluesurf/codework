def threaded-sum [left: list<int>, right: list<int>]: nothing -> int {
  let partials = (
    [$left, $right]
    | par-each --threads 2 --keep-order {|chunk| $chunk | math sum }
  )
  $partials | math sum
}

print (threaded-sum [1, 2, 3] [4, 5, 6])
