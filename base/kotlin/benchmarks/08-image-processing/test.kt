import java.nio.file.Files
import java.nio.file.Path
import java.util.Locale
import kotlin.system.exitProcess

fun main(args: Array<String>) {
    if (args.size < 4) {
        System.err.println("Usage: test <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
        exitProcess(1)
    }

    val inputPath = Path.of(args[0])
    val outputPath = Path.of(args[1])
    val outW = args[2].toInt()
    val outH = args[3].toInt()
    @Suppress("UNUSED_VARIABLE")
    val workers = maxOf(1, args.getOrNull(4)?.toIntOrNull() ?: 1)

    val raw = Files.readAllBytes(inputPath)
    val out = processImage(raw, outW, outH)
    Files.write(outputPath, out.pgmBytes)

    val meanStr = String.format(Locale.US, "%.4f", out.mean)
    println("dimensions ${outW}x${outH} min ${out.minByte} max ${out.maxByte} mean $meanStr sum ${out.pixelSum}")
}
