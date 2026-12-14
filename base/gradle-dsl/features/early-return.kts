fun firstEven(numbers: List<Int>): Int {
    for (number in numbers) {
        if (number % 2 == 0) {
            return number
        }
    }
    return -1
}

println(firstEven(listOf(1, 3, 8, 10)))
println(firstEven(listOf(1, 3, 5)))
