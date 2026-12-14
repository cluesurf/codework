pub fun main()
  val area = {
    val width = 6
    val height = 7
    width * height
  }
  // `width` is out of scope here and would be an unbound identifier error.
  println(area)
