import java.nio.charset.StandardCharsets
import java.nio.file.Files
import java.nio.file.Path
import kotlin.system.exitProcess

fun main(args: Array<String>) {
    if (args.isEmpty()) {
        System.err.println("Usage: test <input_file>")
        exitProcess(1)
    }

    val bytes = Files.readAllBytes(Path.of(args[0]))
    val len = bytes.size
    var pos = 0

    fun nextToken(): String? {
        while (pos < len) {
            val c = bytes[pos].toInt() and 0xFF
            if (c != 32 && c != 9 && c != 10 && c != 13) break
            pos++
        }
        if (pos >= len) return null
        val start = pos
        while (pos < len) {
            val c = bytes[pos].toInt() and 0xFF
            if (c == 32 || c == 9 || c == 10 || c == 13) break
            pos++
        }
        return String(bytes, start, pos - start, StandardCharsets.US_ASCII)
    }

    val nTok = nextToken() ?: exitProcess(1)
    val n = nTok.toInt()
    val count = n * n
    val a = DoubleArray(count)
    val b = DoubleArray(count)
    for (i in 0 until count) {
        a[i] = (nextToken() ?: exitProcess(1)).toDouble()
    }
    for (i in 0 until count) {
        b[i] = (nextToken() ?: exitProcess(1)).toDouble()
    }

    val c = multiplyMatrices(n, a, b)
    val s = summarizeMatrix(n, c)

    println("size ${s.size}")
    println("trace ${formatDouble(s.trace)}")
    println("sum ${formatDouble(s.sum)}")
    println("corners ${formatDouble(s.first)} ${formatDouble(s.middle)} ${formatDouble(s.last)}")
}
