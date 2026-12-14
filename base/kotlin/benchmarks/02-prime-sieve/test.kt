fun main(args: Array<String>) {
    val limit = args.getOrNull(0)?.toIntOrNull() ?: 1_000_000
    val res = sieve(limit)
    println("${res.count} ${res.lastPrime} ${res.sum}")
}
