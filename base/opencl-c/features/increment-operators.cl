__kernel void increment_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        int counter = 5;
        int before = counter++;
        int after = ++counter;
        out[0] = before;
        out[1] = after;
        out[2] = counter;
    }
}
