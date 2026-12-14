fun main() {
    val badge = "\u03BB \uD83D\uDE80"
    val scalars = badge.codePoints().toArray().map { "0x%04X".format(it) }
    println(badge)
    println(scalars)
}
