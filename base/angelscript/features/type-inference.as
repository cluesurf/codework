int sumDoubled() {
    auto nums = array<int> = { 1, 2, 3 };
    auto total = 0;
    for (uint i = 0; i < nums.length(); i++) {
        auto doubled = nums[i] * 2;
        total += doubled;
    }
    return total;
}

void main() {
    print(sumDoubled() + "\n");
}
