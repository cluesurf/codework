import java.nio.file.Files
import java.nio.file.Path
import kotlin.system.exitProcess

fun main(args: Array<String>) {
    if (args.isEmpty()) {
        System.err.println("Usage: test <input_file> [top_n]")
        exitProcess(1)
    }

    val inputPath = Path.of(args[0])
    val topN = maxOf(0, args.getOrNull(1)?.toIntOrNull() ?: 10)
    val bytes = Files.readAllBytes(inputPath)
    println(wordFrequency(bytes, topN))
}
