static int add_ten_locally(int amount) {
    amount = amount + 10;
    return amount;
}

__kernel void call_by_value_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        int price = 50;
        int adjusted = add_ten_locally(price);
        out[0] = adjusted;
        out[1] = price;
    }
}
