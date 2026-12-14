fun firstEven(nums: map<Int, Int>, len: Int): Int {
    let i: Int = 0;
    while (i < len) {
        let value: Int = nums.get(i)!!;
        if (value % 2 == 0) {
            return value;
        }
        i += 1;
    }
    return -1;
}
