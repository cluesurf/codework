fun main(args: Array<String>) {
    val requestedDepth = args.getOrNull(0)?.toIntOrNull() ?: 14
    println(runTrees(requestedDepth))
}
