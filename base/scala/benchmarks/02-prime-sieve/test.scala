object Test {
  def main(args: Array[String]): Unit = {
    val limit = if (args.nonEmpty) args(0).toInt else 1000000
    val res = Code.sieve(limit)
    println(s"${res.count} ${res.lastPrime} ${res.sum}")
  }
}
