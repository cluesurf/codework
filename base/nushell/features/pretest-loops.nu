def halvings [n: int]: nothing -> int {
  mut current = $n
  mut steps = 0
  while $current > 1 {
    $current = $current // 2
    $steps += 1
  }
  $steps
}

print (halvings 16)
print (halvings 1)
