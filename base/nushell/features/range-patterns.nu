def grade [score: int]: nothing -> string {
  match $score {
    90..=100 => "A"
    80..=89 => "B"
    0..=79 => "C"
    _ => "invalid"
  }
}

print (grade 95)
print (grade 80)
print (grade 65)
