fun int readAt(int nums[], int index) {
    return nums[index];
}

[10, 20, 30] @=> int nums[];
<<< readAt(nums, 2) >>>; // 30
// Out-of-bounds index throws ArrayOutofBounds in the ChucK VM
<<< readAt(nums, 5) >>>;
