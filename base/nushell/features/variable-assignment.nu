def update-score []: nothing -> int {
  mut score = 10
  $score = $score + 15
  $score = 40
  $score
}

print (update-score)
