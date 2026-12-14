static int parse_decimal(__constant char *text) {
    int acc = 0;
    for (int i = 0; text[i] != '\0'; ++i) {
        acc = acc * 10 + (text[i] - '0');
    }
    return acc;
}

__kernel void shadowing_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        __constant char *value = "42";
        int parsed = parse_decimal(value);
        {
            int value = parsed;
            {
                int doubled = value * 2;
                int value = doubled;
                out[0] = value;
            }
        }
    }
}
