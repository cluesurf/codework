effect flip
  ctl flip() : bool

pub fun choose-sum() : flip int
  val first = if flip() then 10 else 1
  val second = if flip() then 10 else 1
  first + second

pub fun all-choices(action : () -> <flip|e> a) : e list<a>
  with handler
    return(x) [x]
    ctl flip() resume(True) ++ resume(False)
  action()

pub fun main()
  val results = all-choices(choose-sum)
  println(results.map(fn(x) x.show).join(", "))
