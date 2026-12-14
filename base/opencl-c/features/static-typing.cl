static int line_total(int unit_price, int quantity) {
    return unit_price * quantity;
}

__kernel void static_typing_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        out[0] = line_total(15, 3);
    }
}
