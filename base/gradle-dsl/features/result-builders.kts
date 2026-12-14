@DslMarker
annotation class StringListDsl

@StringListDsl
class StringListBuilder {
    private val entries = mutableListOf<String>()

    operator fun String.unaryPlus() {
        entries.add(this)
    }

    fun build(): List<String> = entries.toList()
}

fun stringList(block: StringListBuilder.() -> Unit): List<String> =
    StringListBuilder().apply(block).build()

fun buildItems(includeBeta: Boolean): List<String> = stringList {
    +"alpha"
    if (includeBeta) {
        +"beta"
    }
    +"gamma"
}

println(buildItems(true))
println(buildItems(false))
