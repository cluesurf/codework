BEGIN {
    file_path = ""
    iterations = 1
    saw_path = 0
    for (i = 1; i < ARGC; i++) {
        if (ARGV[i] == "--iterations" && i + 1 < ARGC) {
            iterations = ARGV[i + 1] + 0
            if (iterations < 1) iterations = 1
            i++
        } else if (!saw_path) {
            file_path = ARGV[i]
            saw_path = 1
        }
    }
    output = ""
    for (k = 0; k < iterations; k++) {
        output = multiply_matrices_file(file_path)
    }
    print output
    exit 0
}
