function first_even(nums) {
    foreach (n in nums) {
        if (n % 2 == 0) {
            return n;
        }
    }
    return -1;
}

print(first_even([3, 7, 4, 9]) + ", " + first_even([1, 5]) + "\n");
