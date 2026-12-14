__kernel void numeric_suffixes_demo(__global ulong *sizes) {
    if (get_global_id(0) == 0) {
        uchar small = (uchar)255u;
        long wide = 1000L;
        float ratio = 0.5f;
        sizes[0] = sizeof(small);
        sizes[1] = sizeof(wide);
        sizes[2] = sizeof(ratio);
        sizes[3] = (ulong)small + (ulong)wide + (ulong)(ratio * 2.0f);
    }
}
