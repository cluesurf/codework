def sum-even-range [start: int, stop: int, step: int]: nothing -> int {
  let second = $start + $step
  $start..$second..$stop | math sum
}

let stepped = 2..4..10
print ($stepped | each {|value| $value })
print (sum-even-range 2 10 2)
