def find_negative(nums) {
    return escape found {
        nums.iterate(fn _, n {
            if (n < 0) {
                found(n)
            }
        })
        null
    }
}

println(find_negative([4, 2, -7, -1]))
