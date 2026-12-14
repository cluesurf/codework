int sumReadOnly(const array<int> &in values) {
    int total = 0;
    for (uint i = 0; i < values.length(); i++) {
        total += values[i];
    }
    return total;
}

void main() {
    array<int> nums = { 2, 4, 6 };
    int before = sumReadOnly(nums);
    nums.insertLast(8);
    int after = sumReadOnly(nums);
    print(before + " -> " + after + "\n");
}
