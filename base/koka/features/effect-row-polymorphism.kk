effect emit
  fun emit(entry : string) : ()

pub fun apply-twice(f : (int) -> e int, x : int) : e int
  f(f(x))

fun log-and-inc(n : int) : emit int
  emit(n.show)
  n + 1

fun with-log(action : () -> <emit|e> a) : e (a, list<string>)
  var entries : list<string> := Nil
  with handler
    return(result) (result, entries.reverse)
    fun emit(entry) entries := Cons(entry, entries)
  action()

pub fun main()
  val pure-result : int = apply-twice(fn(x) x + 1, 3)
  val (logged-result, entries) = with-log { apply-twice(log-and-inc, 3) }
  println(pure-result)
  println(logged-result.show ++ " [" ++ entries.join(", ") ++ "]")
