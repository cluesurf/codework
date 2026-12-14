fn first_even(nums: &[int]) -> int {
    for n in nums {
        if n % 2 == 0 {
            return n;
        }
    }
    return -1;
}
