import java.util.Locale

// Kotlin/JVM automatically bridges kotlin.String <-> java.lang.String
// and Java getters to Kotlin properties (Kotlin/Native bridges NSString on Apple targets).
fun bridgedLength(text: String): Int =
    java.lang.StringBuilder(text).length

fun bridgedUpper(text: String): String =
    java.lang.String.format(Locale.ROOT, "%S", text)

fun main() {
    println(bridgedLength("hello"))
    println(bridgedUpper("hello"))
}
