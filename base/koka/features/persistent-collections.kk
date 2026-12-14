pub fun derive-version(base : list<int>, item : int) : (list<int>, list<int>)
  val next = base ++ [item]
  (base, next)

pub fun main()
  val (base, next) = derive-version([1, 2, 3], 4)
  println("base=" ++ base.map(fn(x) x.show).join(", "))
  println("next=" ++ next.map(fn(x) x.show).join(", "))
