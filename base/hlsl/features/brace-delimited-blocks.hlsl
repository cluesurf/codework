namespace bounds {
    int clamp(int value, int low, int high) {
        if (value < low) {
            return low;
        }
        if (value > high) {
            return high;
        }
        return value;
    }
}

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = bounds::clamp(15, 0, 10);
    results[1] = bounds::clamp(-3, 0, 10);
    results[2] = bounds::clamp(7, 0, 10);
}
