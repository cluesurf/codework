static void record_sign(int n, __constant char **log, int *len) {
    if (n > 0) {
        log[*len] = "pos";
    } else if (n == 0) {
        log[*len] = "zero";
    } else {
        log[*len] = "neg";
    }
    *len += 1;
}

__kernel void conditional_stmt_demo(void) {
    if (get_global_id(0) == 0) {
        __constant char *log[3];
        int len = 0;
        record_sign(4, log, &len);
        record_sign(0, log, &len);
        record_sign(-9, log, &len);
        printf("%s %s %s\n", log[0], log[1], log[2]);
    }
}
