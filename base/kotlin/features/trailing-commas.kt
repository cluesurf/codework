fun joinTwo(
    first: String,
    second: String,
): String = "$first-$second"

fun main() {
    val colors = arrayOf(
        "red",
        "green",
        "blue",
    )
    println(colors.size)
    println(joinTwo(
        colors[0],
        colors[2],
    ))
}
