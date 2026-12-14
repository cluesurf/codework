data class Book(val title: String, val pages: Int) {
    fun summary(): String = "$title ($pages pages)"
}

fun main() {
    val book = Book(title = "SICP", pages = 657)
    println(book.summary())
}
