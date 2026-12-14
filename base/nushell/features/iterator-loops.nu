def total-characters [words: list<string>]: nothing -> int {
  mut count = 0
  for word in $words {
    $count += ($word | str length)
  }
  $count
}

print (total-characters ["ant", "bear", "cat"])
print (total-characters [])
