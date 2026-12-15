BEGIN {
    iterations = 1
    for (i = 1; i < ARGC; i++) {
        if (ARGV[i] == "--iterations" && i + 1 < ARGC) {
            iterations = ARGV[i + 1] + 0
            if (iterations < 1) iterations = 1
            i++
        }
    }
    message = ""
    for (k = 0; k < iterations; k++) {
        message = greet()
    }
    print message
    exit 0
}
