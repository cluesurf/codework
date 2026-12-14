__kernel void wrapping_demo(__global uchar *out) {
    if (get_global_id(0) == 0) {
        uchar wrapped_add = (uchar)((uchar)250 + (uchar)10);
        uchar wrapped_sub = (uchar)((uchar)2 - (uchar)5);
        out[0] = wrapped_add;
        out[1] = wrapped_sub;
    }
}
