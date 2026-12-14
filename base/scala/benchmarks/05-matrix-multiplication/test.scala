import java.nio.charset.StandardCharsets
import java.nio.file.{Files, Path}

object Test {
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

  def main(args: Array[String]): Unit = {
    if (args.isEmpty) {
      System.err.println("Usage: Test <input_file>")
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

    val c = Code.multiply(n, a, b)
    val s = Code.summarize(n, c)
    println(s"size ${s.size}")
    println(s"trace ${Code.fmt(s.trace)}")
    println(s"sum ${Code.fmt(s.sum)}")
    println(s"corners ${Code.fmt(s.first)} ${Code.fmt(s.middle)} ${Code.fmt(s.last)}")
  }
}
