import java.nio.charset.StandardCharsets
import java.nio.file.Files
import java.nio.file.Path
import kotlin.system.exitProcess

fun main(args: Array<String>) {
    if (args.isEmpty()) {
        System.err.println("Usage: test <input_file>")
        exitProcess(1)
    }

    val lines = Files.readAllLines(Path.of(args[0]), StandardCharsets.UTF_8)
    val output = ArrayList<String>()

    for (raw in lines) {
        val line = raw.trim()
        if (line.isEmpty() || line.startsWith("#")) continue
        output.add(evaluateLine(line))
    }

    println(output.joinToString("\n"))
}
