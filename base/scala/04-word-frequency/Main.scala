import java.nio.charset.StandardCharsets
import java.nio.file.{Files, Path}
import scala.collection.mutable

object Main {
  def main(args: Array[String]): Unit = {
    if (args.isEmpty) {
      System.err.println("Usage: Main <input_file> [top_n]")
      System.exit(1)
    }

    val data = Files.readAllBytes(Path.of(args(0)))
    val topN = if (args.length >= 2) args(1).toInt else 10

    val counts = new mutable.HashMap[String, Int]()
    var wordBuf = new Array[Byte](64)
    var wordLen = 0
    var total = 0L

    def flushWord(): Unit = {
      if (wordLen == 0) return
      val word = new String(wordBuf, 0, wordLen, StandardCharsets.US_ASCII)
      counts.put(word, counts.getOrElse(word, 0) + 1)
      total += 1L
      wordLen = 0
    }

    var i = 0
    while (i < data.length) {
      var b = data(i) & 0xFF
      if ((b >= 65 && b <= 90) || (b >= 97 && b <= 122)) {
        if (b <= 90) b += 32
        if (wordLen == wordBuf.length) {
          val next = new Array[Byte](wordBuf.length * 2)
          System.arraycopy(wordBuf, 0, next, 0, wordLen)
          wordBuf = next
        }
        wordBuf(wordLen) = b.toByte
        wordLen += 1
      } else {
        flushWord()
      }
      i += 1
    }
    flushWord()

    val entries = counts.toArray.sortWith { (a, b) =>
      if (a._2 != b._2) a._2 > b._2 else a._1 < b._1
    }

    val limit = math.max(0, math.min(topN, entries.length))
    val sb = new java.lang.StringBuilder()
    var j = 0
    while (j < limit) {
      val e = entries(j)
      sb.append(e._1).append(' ').append(e._2).append('\n')
      j += 1
    }
    sb.append("total ").append(total).append(" unique ").append(counts.size)
    println(sb.toString)
  }
}
