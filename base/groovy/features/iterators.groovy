int oddSquareSum(List<Integer> numbers) {
    return numbers.stream()
        .filter { int n -> n % 2 != 0 }
        .mapToInt { int n -> n * n }
        .sum()
}

assert oddSquareSum([1, 2, 3, 4, 5]) == 35
println oddSquareSum([1, 2, 3, 4, 5])
