fun parity(value: Int): String {
    val label = if (value % 2 == 0) "even" else "odd"
    return label
}

println(parity(4))
println(parity(7))
