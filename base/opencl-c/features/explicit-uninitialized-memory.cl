__kernel void uninitialized_buffer_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        uchar scratch[4];
        scratch[0] = 1;
        scratch[1] = 2;
        scratch[2] = 3;
        scratch[3] = 4;
        int sum = 0;
        for (int i = 0; i < 4; ++i) {
            sum += (int)scratch[i];
        }
        out[0] = sum;
    }
}
