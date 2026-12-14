#version 460 core

int firstEven(int nums[5]) {
    for (int i = 0; i < 5; i++) {
        if ((nums[i] % 2) == 0) {
            return nums[i];
        }
    }
    return -1;
}
