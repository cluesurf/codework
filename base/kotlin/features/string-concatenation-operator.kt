fun concat(first: String, middle: String, last: String): String =
    first + middle + last

fun main() {
    val first = "Ada"
    val last = "Lovelace"
    val fullName = first + " " + last
    println(fullName)
    println(concat("v", "", "2"))
}
