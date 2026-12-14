module demo.PatternMatching

function classifyScore = |score| -> match {
  when score == 100 then "perfect"
  when score >= 80 and score <= 99 then "strong"
  when score >= 60 and score <= 79 then "passing"
  otherwise "retry"
}

function main = |args| {
  println([classifyScore(100), classifyScore(88), classifyScore(65), classifyScore(42)])
}
