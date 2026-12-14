effect shift-eff
  ctl shift(f : ((int) -> int) -> int) : int

pub fun reset(action : () -> shift-eff int) : int
  with handler
    ctl shift(f) f(fn(x) resume(x))
  action()

pub fun main()
  val result = reset { 10 + shift(fn(k) k(3) + k(5)) }
  println(result)
