int firstEven(const array<int> &in nums) {
    for (uint i = 0; i < nums.length(); i++) {
        if (nums[i] % 2 == 0) {
            return nums[i];
        }
    }
    return -1;
}

void main() {
    array<int> nums = { 3, 7, 8, 10 };
    print(firstEven(nums) + "\n");
}
