pub fun record-ping() : ()
  ()

pub fun verify-unit() : bool
  val done : () = record-ping()
  done == ()

pub fun main()
  println(verify-unit())
