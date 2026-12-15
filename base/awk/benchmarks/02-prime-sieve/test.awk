BEGIN {
    limit = 1000000
    iterations = 1
    saw_limit = 0
    for (i = 1; i < ARGC; i++) {
        if (ARGV[i] == "--iterations" && i + 1 < ARGC) {
            iterations = ARGV[i + 1] + 0
            if (iterations < 1) iterations = 1
            i++
        } else if (!saw_limit) {
            limit = ARGV[i] + 0
            saw_limit = 1
        }
    }
    for (k = 0; k < iterations; k++) {
        sieve_primes(limit, res)
    }
    printf "%.0f %.0f %.0f\n", res["count"], res["last"], res["sum"]
    exit 0
}
