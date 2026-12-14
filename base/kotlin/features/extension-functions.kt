fun String.words(): List<String> =
    trim().split(Regex("\\s+"))

fun main() {
    println("alpha beta gamma".words())
}
