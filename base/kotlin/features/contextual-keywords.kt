fun contextualDemo(input: Int): Int {
    val get = input
    val holder = object {
        val doubled: Int
            get() = get * 2
    }
    return holder.doubled
}

fun main() {
    println(contextualDemo(5))
}
