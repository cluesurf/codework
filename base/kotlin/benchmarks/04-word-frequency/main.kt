import java.nio.charset.StandardCharsets
import java.nio.file.Files
import java.nio.file.Path
import kotlin.system.exitProcess

fun main(args: Array<String>) {
    if (args.isEmpty()) {
        System.err.println("Usage: main <input_file> [top_n]")
        exitProcess(1)
    }

    val inputPath = Path.of(args[0])
    val topN = maxOf(0, args.getOrNull(1)?.toIntOrNull() ?: 10)
    val bytes = Files.readAllBytes(inputPath)

    val counts = HashMap<String, IntArray>()
    var totalWords = 0
    var wordBuf = ByteArray(64)
    var wordLen = 0

    fun flushWord() {
        if (wordLen == 0) return
        val word = String(wordBuf, 0, wordLen, StandardCharsets.US_ASCII)
        val holder = counts[word]
        if (holder != null) {
            holder[0]++
        } else {
            counts[word] = intArrayOf(1)
        }
        totalWords++
        wordLen = 0
    }

    for (b in bytes) {
        val code = b.toInt() and 0xFF
        val lower = when {
            code in 65..90 -> (code + 32).toByte()
            code in 97..122 -> code.toByte()
            else -> 0.toByte()
        }
        if (lower.toInt() != 0) {
            if (wordLen == wordBuf.size) {
                wordBuf = wordBuf.copyOf(wordBuf.size * 2)
            }
            wordBuf[wordLen++] = lower
        } else {
            flushWord()
        }
    }
    flushWord()

    val entries = counts.entries.sortedWith { a, b ->
        val cmp = b.value[0].compareTo(a.value[0])
        if (cmp != 0) cmp else a.key.compareTo(b.key)
    }

    val limit = minOf(topN, entries.size)
    val sb = StringBuilder()
    for (i in 0 until limit) {
        val entry = entries[i]
        sb.append(entry.key).append(' ').append(entry.value[0]).append('\n')
    }
    sb.append("total ").append(totalWords).append(" unique ").append(counts.size)
    println(sb.toString())
}
