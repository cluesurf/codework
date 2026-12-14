fn readAt(nums, index) {
    nums[index]
}

let nums = [10, 20, 30];
print(readAt(nums, 2)); // 30

let out_of_bounds = try {
    readAt(nums, 5)
} catch (err) {
    `bounds error: ${err}`
};
print(out_of_bounds);
