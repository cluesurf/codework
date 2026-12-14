pub fun classify-sign(n : int) : string
  if n > 0 then
    "positive"
  else if n == 0 then
    "zero"
  else
    "negative"

pub fun main()
  println(classify-sign(5))
  println(classify-sign(0))
  println(classify-sign(-2))
