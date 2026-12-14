__kernel void saturating_demo(__global uchar *out) {
    if (get_global_id(0) == 0) {
        uchar clamped_high = add_sat((uchar)250, (uchar)20);
        uchar clamped_low = sub_sat((uchar)5, (uchar)12);
        out[0] = clamped_high;
        out[1] = clamped_low;
    }
}
