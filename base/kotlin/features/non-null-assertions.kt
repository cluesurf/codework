fun requireUpper(text: String?): String =
    text!!.uppercase()

fun main() {
    println(requireUpper("ada"))
    // requireUpper(null) throws NullPointerException at runtime
}
