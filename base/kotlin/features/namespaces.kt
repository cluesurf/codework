package demo

object Csv {
    fun format(items: List<String>): String = items.joinToString(",")
}

object Tsv {
    fun format(items: List<String>): String = items.joinToString("\t")
}

fun main() {
    val row = listOf("a", "b")
    println(Csv.format(row))
    println(Tsv.format(row))
}
