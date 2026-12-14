pub fun block-scope-demo() : (int, int)
  val total = 10
  val inner-total = {
    val total = 25
    total
  }
  (inner-total, total)

pub fun main()
  val (inner-val, outer-val) = block-scope-demo()
  println(inner-val.show ++ ", " ++ outer-val.show)
