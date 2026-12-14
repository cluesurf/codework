access(all) fun firstEven(_ nums: [Int]): Int {
    for n in nums {
        if n % 2 == 0 {
            return n
        }
    }
    return -1
}

access(all) fun main(): [Int] {
    return [
        firstEven([1, 3, 8, 10]),
        firstEven([1, 3, 5])
    ]
}
