function clamp(Numeric $value, Numeric $low, Numeric $high) >> Numeric {
  if $value < $low {
    $low
  } elsif $value > $high {
    $high
  } else {
    $value
  }
}

$bounded = clamp(150, 0, 100)
