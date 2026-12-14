static int string_length(__constant char *text) {
    int count = 0;
    while (text[count] != '\0') {
        count += 1;
    }
    return count;
}

__kernel void string_literals_demo(__global int *out_len) {
    if (get_global_id(0) == 0) {
        __constant char *greeting = "Hello, \"world\"\n";
        out_len[0] = string_length(greeting);
        printf("%s", greeting);
    }
}
