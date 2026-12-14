proc grade(score: int): string =
  case score
  of 90..100: "A"
  of 80..89: "B"
  of 0..79: "C"
  else: "invalid"

echo grade(95)
echo grade(80)
echo grade(65)
