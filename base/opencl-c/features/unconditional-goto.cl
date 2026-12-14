static int process(bool ok1, bool ok2, __constant char **status) {
    int cleaned = 0;
    *status = "ok+cleaned";
    if (!ok1) {
        *status = "err1+cleaned";
        goto cleanup;
    }
    if (!ok2) {
        *status = "err2+cleaned";
        goto cleanup;
    }
cleanup:
    cleaned = 1;
    return cleaned;
}

__kernel void goto_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        __constant char *s1 = NULL;
        __constant char *s2 = NULL;
        out[0] = process(true, true, &s1);
        out[1] = process(false, true, &s2);
        printf("%s | %s\n", s1, s2);
    }
}
