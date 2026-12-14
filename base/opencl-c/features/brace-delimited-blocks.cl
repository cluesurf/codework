static int clamp(int value, int low, int high) {
    if (value < low) {
        return low;
    }
    if (value > high) {
        return high;
    }
    return value;
}

__kernel void clamp_demo(__global int *results) {
    if (get_global_id(0) == 0) {
        results[0] = clamp(15, 0, 10);
        results[1] = clamp(-3, 0, 10);
        results[2] = clamp(7, 0, 10);
    }
}
