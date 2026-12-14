function readAt(nums, index) {
    return nums[index];
}

local nums = [10, 20, 30];
print(readAt(nums, 2) + "\n");
try {
    readAt(nums, 5);
} catch (err) {
    print("caught: " + err + "\n");
}
