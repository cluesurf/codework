import java.nio.charset.StandardCharsets
import java.nio.file.Files
import java.nio.file.Path
import java.util.Locale
import kotlin.math.abs
import kotlin.system.exitProcess

fun main(args: Array<String>) {
    if (args.isEmpty()) {
        System.err.println("Usage: main <input_file>")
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

    val c = DoubleArray(count)
    for (i in 0 until n) {
        val iRow = i * n
        for (k in 0 until n) {
            val aik = a[iRow + k]
            val kRow = k * n
            for (j in 0 until n) {
                c[iRow + j] += aik * b[kRow + j]
            }
        }
    }

    var trace = 0.0
    for (i in 0 until n) {
        trace += c[i * n + i]
    }
    var sum = 0.0
    for (i in 0 until count) {
        sum += c[i]
    }

    val mid = n / 2
    fun fmt(v: Double): String {
        val normalized = if (abs(v) < 1e-12) 0.0 else v
        return String.format(Locale.US, "%.6f", normalized)
    }

    println("size $n")
    println("trace ${fmt(trace)}")
    println("sum ${fmt(sum)}")
    println("corners ${fmt(c[0])} ${fmt(c[mid * n + mid])} ${fmt(c[count - 1])}")
}
