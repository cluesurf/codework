static int get_index(int *call_counter) {
    *call_counter += 1;
    return 1;
}

static void bump_slot(int *counts, int *call_counter) {
    counts[get_index(call_counter)] += 5;
}

__kernel void compound_assignment_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        int counts[2] = {10, 20};
        int call_counter = 0;
        bump_slot(counts, &call_counter);
        out[0] = counts[0];
        out[1] = counts[1];
        out[2] = call_counter;
    }
}
