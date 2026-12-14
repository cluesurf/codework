pub fun classify(temp : int) : string
  val tier =
    if temp >= 30 then "hot"
    else if temp >= 15 then "mild"
    else "cold"
  tier

pub fun main()
  println(classify(32))
  println(classify(20))
  println(classify(5))
