int readAt(const array<int> &in nums, uint index) {
    return nums[index];
}

void main() {
    array<int> nums = { 10, 20, 30 };
    print(readAt(nums, 2) + "\n");
    try {
        print(readAt(nums, 5) + "\n");
    } catch {
        print("out of bounds\n");
    }
}
