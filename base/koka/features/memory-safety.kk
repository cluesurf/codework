// Perceus reference counting borrows `^items` without consuming ownership and requires no tracing GC.
pub fun sum-slice(^items : list<int>) : int
  items.foldl(0, fn(acc, n) acc + n)

pub fun main()
  val values = [2, 4, 6]
  val total = sum-slice(values)
  val extended = values ++ [8]
  println("sum=" ++ total.show ++ ", len=" ++ extended.length.show)
