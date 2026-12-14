import java.nio.file.{Files, Path}

object Test {
  def main(args: Array[String]): Unit = {
    if (args.isEmpty) {
      System.err.println("Usage: Test <input_file> [top_n]")
      System.exit(1)
    }

    val data = Files.readAllBytes(Path.of(args(0)))
    val topN = if (args.length >= 2) args(1).toInt else 10
    println(Code.wordFrequency(data, topN))
  }
}
