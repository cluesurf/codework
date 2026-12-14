version 1.1

workflow pair_demo {
  Pair[String, Int] scientist = ("Ada", 1843)

  output {
    String name = scientist.left
    Int year = scientist.right
  }
}
