object Code {
  final case class SieveResult(count: Long, lastPrime: Int, sum: Long)

  def sieve(limit: Int): SieveResult = {
    if (limit < 2) {
      return SieveResult(0L, 0, 0L)
    }

    val isPrime = new Array[Byte](limit + 1)
    java.util.Arrays.fill(isPrime, 2, limit + 1, 1.toByte)

    var p = 2
    while (p.toLong * p.toLong <= limit) {
      if (isPrime(p) != 0) {
        var m = p.toLong * p.toLong
        while (m <= limit) {
          isPrime(m.toInt) = 0
          m += p
        }
      }
      p += 1
    }

    var count = 0L
    var lastPrime = 0
    var sum = 0L
    var i = 2
    while (i <= limit) {
      if (isPrime(i) != 0) {
        count += 1L
        lastPrime = i
        sum += i.toLong
      }
      i += 1
    }

    SieveResult(count, lastPrime, sum)
  }
}
