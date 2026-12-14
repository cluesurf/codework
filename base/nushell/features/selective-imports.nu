module stats {
  export def min [a: int, b: int]: nothing -> int {
    if $a < $b { $a } else { $b }
  }

  export def max [a: int, b: int]: nothing -> int {
    if $a > $b { $a } else { $b }
  }

  export def abs [n: int]: nothing -> int {
    if $n < 0 { 0 - $n } else { $n }
  }
}

use stats [min, max]

print (min 3 7)
print (max 3 7)
# Calling `abs -3` fails because only `min` and `max` were imported.
