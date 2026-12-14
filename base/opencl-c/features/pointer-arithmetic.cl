__kernel void pointer_arithmetic_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        int values[4] = {10, 20, 30, 40};
        int *ptr = &values[0];
        out[0] = *(ptr + 2);
        out[1] = (int)((ptr + 3) - ptr);
    }
}
