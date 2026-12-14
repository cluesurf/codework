fun main() {
    val poem = """
        first
          second
    """.trimIndent()
    println(poem.lines())
    println(poem.startsWith("first"))
}
