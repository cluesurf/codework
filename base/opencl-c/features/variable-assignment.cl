static int compute_score(void) {
    int score = 10;
    score = score + 15;
    score = 40;
    return score;
}

__kernel void variable_assignment_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        out[0] = compute_score();
    }
}
