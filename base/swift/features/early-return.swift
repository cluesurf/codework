func firstEven(_ nums: [Int]) -> Int {
    for num in nums {
        if num.isMultiple(of: 2) {
            return num
        }
    }
    return -1
}

print(firstEven([1, 3, 8, 10]))
print(firstEven([1, 3, 5]))
