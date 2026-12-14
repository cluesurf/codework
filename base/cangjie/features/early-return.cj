func firstEven(nums: Array<Int64>): Int64 {
    for (n in nums) {
        if (n % 2 == 0) {
            return n
        }
    }
    return -1
}

main() {
    println(firstEven([1, 3, 8, 10]))
    println(firstEven([1, 3, 5]))
}
