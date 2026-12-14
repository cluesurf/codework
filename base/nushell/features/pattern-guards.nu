def compare-pair [x: int, y: int]: nothing -> string {
  match [$x, $y] {
    [$a, $b] if $a == $b => "equal"
    [$a, $b] if $a > $b => "greater"
    [$a, $b] if $a < $b => "less"
    _ => "unreachable"
  }
}

print (compare-pair 3 3)
print (compare-pair 5 2)
print (compare-pair 1 4)
