module tuples {
  pure val record: (str, int) = ("Ada", 1843)
  pure val first: str = record._1
  pure val second: int = record._2

  run tuplesTest = assert(first == "Ada" and second == 1843)
}
