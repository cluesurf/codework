__kernel void radix_literals_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        int binary_val = 0b101010;
        int octal_val = 052;
        int hex_val = 0x2A;
        bool all_equal = (binary_val == 42) && (octal_val == 42) && (hex_val == 42);
        out[0] = binary_val;
        out[1] = all_equal ? 1 : 0;
    }
}
