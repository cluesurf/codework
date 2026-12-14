import groovy.transform.CompileStatic

@CompileStatic
Map<String, Object> sieve(int limit) {
    if (limit < 2) {
        return [count: 0, lastPrime: 0, sum: 0L] as Map<String, Object>
    }

    boolean[] isPrime = new boolean[limit + 1]
    Arrays.fill(isPrime, 2, limit + 1, true)

    int root = (int) Math.sqrt((double) limit)
    for (int p = 2; p <= root; p++) {
        if (isPrime[p]) {
            int start = p * p
            for (int m = start; m <= limit; m += p) {
                isPrime[m] = false
            }
        }
    }

    int count = 0
    int lastPrime = 0
    long total = 0L
    for (int i = 2; i <= limit; i++) {
        if (isPrime[i]) {
            count++
            lastPrime = i
            total += i
        }
    }

    return [count: count, lastPrime: lastPrime, sum: total] as Map<String, Object>
}
