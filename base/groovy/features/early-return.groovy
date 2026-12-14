int firstEven(List<Integer> numbers) {
    for (int number : numbers) {
        if (number % 2 == 0) {
            return number
        }
    }
    return -1
}

assert firstEven([1, 3, 8, 10]) == 8
assert firstEven([1, 3, 5]) == -1
println([firstEven([1, 3, 8, 10]), firstEven([1, 3, 5])])
