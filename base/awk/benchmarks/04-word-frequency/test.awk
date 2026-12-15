BEGIN {
    file_path = ""
    top_count = 10
    iterations = 1
    pos_index = 0
    for (i = 1; i < ARGC; i++) {
        if (ARGV[i] == "--iterations" && i + 1 < ARGC) {
            iterations = ARGV[i + 1] + 0
            if (iterations < 1) iterations = 1
            i++
        } else {
            pos_index++
            if (pos_index == 1) file_path = ARGV[i]
            else if (pos_index == 2) top_count = ARGV[i] + 0
        }
    }
    output = ""
    for (k = 0; k < iterations; k++) {
        output = word_frequency_file(file_path, top_count)
    }
    print output
    exit 0
}
