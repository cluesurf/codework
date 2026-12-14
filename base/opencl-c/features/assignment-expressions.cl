static int word_length(__constant char *word) {
    int length = 0;
    while (word[length] != '\0') {
        length += 1;
    }
    return length;
}

static int count_long_words(__constant char *const *words, int count) {
    int matches = 0;
    int len = 0;
    for (int i = 0; i < count; ++i) {
        if ((len = word_length(words[i])) > 3) {
            matches += (len > 3) ? 1 : 0;
        }
    }
    return matches;
}

__kernel void assignment_expr_demo(__global int *out) {
    if (get_global_id(0) == 0) {
        __constant char *words[4] = {"cat", "apple", "dog", "banana"};
        out[0] = count_long_words(words, 4);
    }
}
