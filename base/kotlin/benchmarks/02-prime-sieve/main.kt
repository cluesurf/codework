fun main(args: Array<String>) {
    val limit = args.getOrNull(0)?.toIntOrNull() ?: 1_000_000
    if (limit < 2) {
        println("0 0 0")
        return
    }

    val isPrime = ByteArray(limit + 1) { 1 }
    isPrime[0] = 0
    isPrime[1] = 0

    var p = 2
    while (p <= limit / p) {
        if (isPrime[p].toInt() == 1) {
            var m = p * p
            while (m <= limit) {
                isPrime[m] = 0
                m += p
            }
        }
        p++
    }

    var count = 0
    var lastPrime = 0
    var sum = 0L
    for (i in 2..limit) {
        if (isPrime[i].toInt() == 1) {
            count++
            lastPrime = i
            sum += i.toLong()
        }
    }

    println("$count $lastPrime $sum")
}
