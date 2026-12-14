import java.util.Locale

object Code {
  final case class MatrixSummary(size: Int, trace: Double, sum: Double, first: Double, middle: Double, last: Double)

  def fmt(v: Double): String = {
    val normalized = if (math.abs(v) < 1e-12) 0.0 else v
    String.format(Locale.US, "%.6f", Double.box(normalized))
  }

  def multiply(n: Int, a: Array[Double], b: Array[Double]): Array[Double] = {
    val count = n * n
    val c = new Array[Double](count)
    var i = 0
    while (i < n) {
      val iRow = i * n
      var k = 0
      while (k < n) {
        val aik = a(iRow + k)
        val kRow = k * n
        var j = 0
        while (j < n) {
          c(iRow + j) += aik * b(kRow + j)
          j += 1
        }
        k += 1
      }
      i += 1
    }
    c
  }

  def summarize(n: Int, c: Array[Double]): MatrixSummary = {
    val count = n * n
    var trace = 0.0
    var i = 0
    while (i < n) {
      trace += c(i * n + i)
      i += 1
    }

    var sum = 0.0
    i = 0
    while (i < count) {
      sum += c(i)
      i += 1
    }

    val mid = n / 2
    MatrixSummary(n, trace, sum, c(0), c(mid * n + mid), c(count - 1))
  }
}
