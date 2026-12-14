fn first_even(nums: i32[:]) -> i32 {
    for n in nums {
        if n % 2 == 0 {
            return n;
        }
    }
    return -1;
}

fn main() {
    print(first_even([3, 7, 4, 10]), " ", first_even([1, 5, 9])); // 4 -1
}
