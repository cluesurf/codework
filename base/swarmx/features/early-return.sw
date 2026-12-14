module search

pub def first_even(nums: list<int>) -> int {
    for n in nums {
        if n % 2 == 0 {
            return n
        }
    }
    return -1
}

test "early return exits on first match" {
    assert first_even([3, 7, 4, 8]) == 4
    assert first_even([1, 3, 5]) == -1
}
