__kernel void bitwise_demo(__global uint *out) {
    if (get_global_id(0) == 0) {
        uint mask_a = 0b1100u;
        uint mask_b = 0b1010u;
        out[0] = mask_a & mask_b;
        out[1] = mask_a | mask_b;
        out[2] = mask_a ^ mask_b;
        out[3] = (~mask_a) & 0xFu;
    }
}
