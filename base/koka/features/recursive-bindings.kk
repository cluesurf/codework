pub fun compute-factorials() : div (int, int)
  fun factorial(n : int) : div int
    if n <= 1 then 1
    else n * factorial(n - 1)
  (factorial(5), factorial(0))

pub fun main()
  val (f5, f0) = compute-factorials()
  println(f5.show ++ ", " ++ f0.show)
