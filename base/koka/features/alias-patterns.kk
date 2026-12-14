pub fun inspect(pair : (int, int)) : (int, (int, int))
  match pair
    (x, y) as whole -> (x + y, whole)

pub fun main()
  val (sum1, (a1, b1)) = inspect((3, 7))
  val (sum2, (a2, b2)) = inspect((0, 5))
  println(sum1.show ++ " (" ++ a1.show ++ ", " ++ b1.show ++ ")")
  println(sum2.show ++ " (" ++ a2.show ++ ", " ++ b2.show ++ ")")
