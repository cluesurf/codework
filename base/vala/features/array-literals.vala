struct ArraySummary {
    public int length;
    public int first;
    public int last;
}

ArraySummary inspect_primes () {
    int[] primes = { 2, 3, 5, 7, 11 };
    return ArraySummary () {
        length = primes.length,
        first = primes[0],
        last = primes[primes.length - 1]
    };
}

void main () {
    var summary = inspect_primes ();
    print ("(%d, %d, %d)\n", summary.length, summary.first, summary.last);
}
