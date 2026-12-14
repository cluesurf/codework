__kernel void shift_operators_demo(__global int *signed_out, __global uint *unsigned_out) {
    if (get_global_id(0) == 0) {
        int left_shift = 3 << 2;
        int arith_right = (-16) >> 2;
        uint logical_right = ((uint)(-16)) >> 2u;
        signed_out[0] = left_shift;
        signed_out[1] = arith_right;
        unsigned_out[0] = logical_right;
    }
}
