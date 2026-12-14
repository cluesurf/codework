main() {
    let numbers = [1, 2, 3]
    var total = 0
    for (n in numbers) {
        let doubled = n * 2
        total += doubled
    }
    println(total)
}
