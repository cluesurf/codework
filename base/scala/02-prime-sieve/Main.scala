object Main {
  def main(args: Array[String]): Unit = {
    val limit = if (args.nonEmpty) args(0).toInt else 1000000

    if (limit < 2) {
      println("0 0 0")
      return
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

    println(s"$count $lastPrime $sum")
  }
}
