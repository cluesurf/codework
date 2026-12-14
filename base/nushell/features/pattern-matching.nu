def classify-score [score: int]: nothing -> string {
  match $score {
    100 => "perfect"
    80..=99 => "strong"
    60..=79 => "passing"
    _ => "retry"
  }
}

print (classify-score 100)
print (classify-score 88)
print (classify-score 65)
print (classify-score 42)
