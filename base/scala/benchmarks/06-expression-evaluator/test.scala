import java.nio.charset.StandardCharsets
import java.nio.file.{Files, Path}

object Test {
  def main(args: Array[String]): Unit = {
    if (args.isEmpty) {
      System.err.println("Usage: Test <input_file>")
      System.exit(1)
    }

    val lines = Files.readAllLines(Path.of(args(0)), StandardCharsets.UTF_8)
    val sb = new java.lang.StringBuilder()
    var first = true

    val iter = lines.iterator()
    while (iter.hasNext) {
      val line = iter.next().trim
      if (line.nonEmpty && !line.startsWith("#")) {
        if (!first) sb.append('\n')
        first = false
        sb.append(Code.evaluateLine(line))
      }
    }

    println(sb.toString)
  }
}
