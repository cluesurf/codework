import java.nio.charset.StandardCharsets
import java.nio.file.{Files, Path}
import java.util.Locale

object Main {
  private final class TokenReader(private val bytes: Array[Byte]) {
    private var pos = 0

    def nextToken(): String = {
      val len = bytes.length
      while (pos < len) {
        val c = bytes(pos) & 0xFF
        if (c != 32 && c != 9 && c != 10 && c != 13) {
          val start = pos
          while (pos < len) {
            val ch = bytes(pos) & 0xFF
            if (ch == 32 || ch == 9 || ch == 10 || ch == 13) {
              return new String(bytes, start, pos - start, StandardCharsets.US_ASCII)
            }
            pos += 1
          }
          return new String(bytes, start, pos - start, StandardCharsets.US_ASCII)
        }
        pos += 1
      }
      null
    }
  }

  private def fmt(v: Double): String = {
    val normalized = if (math.abs(v) < 1e-12) 0.0 else v
    String.format(Locale.US, "%.6f", Double.box(normalized))
  }

  def main(args: Array[String]): Unit = {
    if (args.isEmpty) {
      System.err.println("Usage: Main <input_file>")
      System.exit(1)
    }

    val reader = new TokenReader(Files.readAllBytes(Path.of(args(0))))
    val nTok = reader.nextToken()
    if (nTok == null) System.exit(1)
    val n = nTok.toInt
    val count = n * n

    val a = new Array[Double](count)
    val b = new Array[Double](count)
    var idx = 0
    while (idx < count) {
      val tok = reader.nextToken()
      if (tok == null) System.exit(1)
      a(idx) = tok.toDouble
      idx += 1
    }
    idx = 0
    while (idx < count) {
      val tok = reader.nextToken()
      if (tok == null) System.exit(1)
      b(idx) = tok.toDouble
      idx += 1
    }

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

    var trace = 0.0
    i = 0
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
    println(s"size $n")
    println(s"trace ${fmt(trace)}")
    println(s"sum ${fmt(sum)}")
    println(s"corners ${fmt(c(0))} ${fmt(c(mid * n + mid))} ${fmt(c(count - 1))}")
  }
}
