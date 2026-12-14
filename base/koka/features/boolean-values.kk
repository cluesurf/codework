pub fun main()
  val is-ready : bool = True
  val has-error : bool = False
  val can-run = is-ready && !has-error
  val should-abort = !is-ready || has-error
  val comparison = False || (3 > 5)
  // Integers such as `1` cannot be used where `bool` is required.
  println(can-run.show ++ ", " ++ should-abort.show ++ ", " ++ comparison.show)
