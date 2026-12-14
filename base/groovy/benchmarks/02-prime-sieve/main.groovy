import groovy.transform.CompileStatic

@CompileStatic
void runSieve(int limit) {
    if (limit < 2) {
        println "0 0 0"
        return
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

    println "${count} ${lastPrime} ${total}"
}

int limit = args.length > 0 ? Integer.parseInt(args[0]) : 1000000
runSieve(limit)
