__constant int MAX_RETRIES = 3;

static int total_attempts(int extra) {
    return MAX_RETRIES + extra;
}

__kernel void constant_decl_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        out[0] = total_attempts(2);
    }
}
