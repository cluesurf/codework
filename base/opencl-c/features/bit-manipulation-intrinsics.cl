static uint3 inspect_bits(uint value) {
    uint ones = popcount(value);
    uint leading = clz(value);
    uint rotated = rotate(value, 4u);
    return (uint3)(ones, leading, rotated);
}

__kernel void bit_intrinsics_demo(__global uint3 *out) {
    if (get_global_id(0) == 0) {
        out[0] = inspect_bits(0x000000F5u);
    }
}
