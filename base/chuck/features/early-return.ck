fun int firstEven(int nums[]) {
    for (0 => int i; i < nums.size(); i++) {
        if (nums[i] % 2 == 0) {
            return nums[i];
        }
    }
    return -1;
}

<<< firstEven([3, 5, 8, 10]), firstEven([1, 3, 5]) >>>; // 8 -1
