val colors = listOf(
    "red",
    "green",
    "blue",
)

fun joinTwo(
    first: String,
    second: String,
): String = "$first-$second"

println(colors.size)
println(
    joinTwo(
        "red",
        "blue",
    )
)
