fn first_even(nums) {
    for n in nums {
        if n % 2 == 0 {
            return n;
        }
    }
    -1
}

print(first_even([3, 7, 8, 12])); // 8
print(first_even([1, 3, 5]));     // -1
