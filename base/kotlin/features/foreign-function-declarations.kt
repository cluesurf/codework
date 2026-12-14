// Kotlin declares external foreign functions with `external`
// (linked via JNI on JVM, cinterop on Kotlin/Native, or JS externals on Kotlin/JS).
object LibC {
    @JvmStatic
    external fun abs(value: Int): Int
}

fun invokeForeignAbs(): Pair<Int, Int> =
    LibC.abs(-42) to LibC.abs(17)

fun main() {
    val (positive, unchanged) = invokeForeignAbs()
    println("$positive, $unchanged")
}
