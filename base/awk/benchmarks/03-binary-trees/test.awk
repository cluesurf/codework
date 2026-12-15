BEGIN {
    depth = 14
    iterations = 1
    saw_depth = 0
    for (i = 1; i < ARGC; i++) {
        if (ARGV[i] == "--iterations" && i + 1 < ARGC) {
            iterations = ARGV[i + 1] + 0
            if (iterations < 1) iterations = 1
            i++
        } else if (!saw_depth) {
            depth = ARGV[i] + 0
            saw_depth = 1
        }
    }
    output = ""
    for (k = 0; k < iterations; k++) {
        output = run_binary_trees(depth)
    }
    print output
    exit 0
}
