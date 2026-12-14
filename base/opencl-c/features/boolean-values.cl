__kernel void boolean_values_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        bool is_ready = true;
        bool has_error = false;
        bool can_proceed = is_ready && !has_error;
        bool failed = !is_ready || has_error || (3 > 5);
        out[0] = can_proceed ? 1 : 0;
        out[1] = failed ? 1 : 0;
    }
}
