pub fun inspect-primes() : (int, int, int)
  val primes = [2, 3, 5, 7, 11]
  (primes.length, primes.head.default(0), primes.last.default(0))

pub fun main()
  val (count, first, final-item) = inspect-primes()
  println("(" ++ count.show ++ ", " ++ first.show ++ ", " ++ final-item.show ++ ")")
