object Test {
  def main(args: Array[String]): Unit = {
    val requestedDepth = if (args.nonEmpty) args(0).toInt else 14
    println(Code.runTrees(requestedDepth))
  }
}
