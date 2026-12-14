object Csv {
    fun format(values: List<String>): String = values.joinToString(",")
}

object Tsv {
    fun format(values: List<String>): String = values.joinToString("\t")
}

val row = listOf("a", "b")
println(Csv.format(row))
println(Tsv.format(row))
