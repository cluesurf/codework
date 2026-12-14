pub fun main()
  val badge = "\u03BB \U01F680"
  val scalars = badge.list.map(fn(c) c.int)
  println(badge)
  println(scalars.map(fn(x) x.show).join(", "))
