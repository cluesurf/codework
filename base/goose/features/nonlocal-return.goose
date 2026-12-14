fn each<F>(nums: i32[:], body: F) {
    for item in nums {
        body(item);
    }
}

fn find_negative(nums: i32[:]) -> i32 {
    each(nums) {
        if it < 0 {
            return it from find_negative;
        }
    };
    return 0;
}

fn main() {
    print(find_negative([4, 9, -3, -8])); // -3
}
