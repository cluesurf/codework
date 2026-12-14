import java.nio.file.{Files, Path}
import java.util.Locale

object Test {
  def main(args: Array[String]): Unit = {
    if (args.length < 4) {
      System.err.println("Usage: Test <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
      System.exit(1)
    }

    val inputPath = Path.of(args(0))
    val outputPath = Path.of(args(1))
    val outW = args(2).toInt
    val outH = args(3).toInt

    val raw = Files.readAllBytes(inputPath)
    val out = Code.processImage(raw, outW, outH)
    Files.write(outputPath, out.pgmBytes)

    val meanStr = String.format(Locale.US, "%.4f", Double.box(out.mean))
    println(s"dimensions ${outW}x$outH min ${out.minByte} max ${out.maxByte} mean $meanStr sum ${out.pixelSum}")
  }
}
