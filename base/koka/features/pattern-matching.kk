pub fun classify-score(score : int) : string
  match score
    100 -> "perfect"
    s | s >= 80 && s <= 99 -> "strong"
    s | s >= 60 && s <= 79 -> "passing"
    _ -> "retry"

pub fun main()
  println(classify-score(100))
  println(classify-score(88))
  println(classify-score(65))
  println(classify-score(42))
