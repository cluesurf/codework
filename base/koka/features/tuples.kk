pub fun main()
  val entry : (string, int) = ("Ada", 1843)
  val name = entry.fst
  val year = entry.snd
  println(name ++ ", " ++ year.show)
