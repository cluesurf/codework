__kernel void hex_floats_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        float exact_half_plus = 0x1.8p-1f;
        float sixteen = 0x1.0p4f;
        out[0] = (exact_half_plus == 0.75f) ? 1 : 0;
        out[1] = (sixteen == 16.0f) ? 1 : 0;
    }
}
