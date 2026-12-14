fn first_even(nums: &List<i64>): i64 {
    for n in nums {
        if n % 2 == 0 {
            return n;
        }
    }
    return -1;
}

const sample: List<i64> = [3, 7, 8, 12];
const found: i64 = first_even(&sample);
