def first_even(nums) :int {
    for n in nums {
        if (n % 2 == 0) {
            return n
        }
    }
    return -1
}

println(first_even([3, 7, 4, 9, 8]))
println(first_even([1, 3, 5]))
