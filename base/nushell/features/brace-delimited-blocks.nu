def clamp [value: int, low: int, high: int]: nothing -> int {
  if $value < $low {
    $low
  } else if $value > $high {
    $high
  } else {
    $value
  }
}

print (clamp 15 0 10)
print (clamp -3 0 10)
print (clamp 7 0 10)
