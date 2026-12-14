int first_even(int nums[4]) {
    for (uint i = 0u; i < 4u; ++i) {
        if ((nums[i] % 2) == 0) {
            return nums[i];
        }
    }
    return -1;
}

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    int withEven[4] = { 1, 3, 8, 10 };
    int allOdd[4] = { 1, 3, 5, 7 };
    results[0] = first_even(withEven);
    results[1] = first_even(allOdd);
}
